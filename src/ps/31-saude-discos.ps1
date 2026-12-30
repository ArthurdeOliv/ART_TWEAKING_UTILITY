# ===================== SAUDE E VELOCIDADE DOS DISCOS (menu C, opcao 6) =====================
# A saude vem do proprio Windows. A velocidade e medida com um arquivo temporario em uma unidade de cada
# disco, sem o cache do Windows. O arquivo some ao ser fechado, mesmo se a janela for fechada no meio.
function Add-ArtDiskBenchType {
    if ('ArtDiskBench' -as [type]) { return }
    Add-Type -TypeDefinition @'
using System;
using System.ComponentModel;
using System.Diagnostics;
using System.Runtime.InteropServices;
using System.Threading;
using Microsoft.Win32.SafeHandles;

public static class ArtDiskBench {
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    static extern SafeFileHandle CreateFileW(string name, uint access, uint share, IntPtr sec, uint disp, uint flags, IntPtr template);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool ReadFile(SafeFileHandle h, IntPtr buf, int count, out int done, IntPtr ov);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool WriteFile(SafeFileHandle h, IntPtr buf, int count, out int done, IntPtr ov);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool SetFilePointerEx(SafeFileHandle h, long pos, IntPtr newPos, uint method);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr VirtualAlloc(IntPtr addr, UIntPtr size, uint type, uint protect);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool VirtualFree(IntPtr addr, UIntPtr size, uint type);

    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool DeviceIoControl(SafeFileHandle h, uint code, byte[] input, int inputSize, byte[] output, int outputSize, out int done, IntPtr ov);

    const int Depth = 8;
    // Sem cache e gravacao direta.
    const uint Direct = 0x20000000 | 0x80000000;
    const int Big = 1048576;
    const int Small = 4096;

    static void Seek(SafeFileHandle h, long pos) {
        if (!SetFilePointerEx(h, pos, IntPtr.Zero, 0)) throw new Win32Exception(Marshal.GetLastWin32Error());
    }

    static void Move(SafeFileHandle h, IntPtr buf, int count, bool write) {
        int done;
        bool ok = write ? WriteFile(h, buf, count, out done, IntPtr.Zero) : ReadFile(h, buf, count, out done, IntPtr.Zero);
        if (!ok) throw new Win32Exception(Marshal.GetLastWin32Error());
        if (done != count) throw new Exception("leitura ou escrita incompleta");
    }

    static double MBs(long bytes, Stopwatch sw) {
        return bytes / 1000000.0 / Math.Max(sw.Elapsed.TotalSeconds, 0.001);
    }

    static SafeFileHandle Open(string path, uint disposition, uint flags) {
        // Compartilha leitura, escrita e exclusao para as outras threads abrirem o mesmo arquivo.
        SafeFileHandle h = CreateFileW(path, 0xC0000000, 7, IntPtr.Zero, disposition, flags, IntPtr.Zero);
        if (h.IsInvalid) throw new Win32Exception(Marshal.GetLastWin32Error());
        return h;
    }

    static IntPtr NewBuffer() {
        // Buffer do VirtualAlloc: alinhado ao setor, exigencia do modo sem cache.
        IntPtr buf = VirtualAlloc(IntPtr.Zero, (UIntPtr)(uint)Big, 0x3000, 0x04);
        if (buf == IntPtr.Zero) throw new Win32Exception(Marshal.GetLastWin32Error());
        // Dados aleatorios: SSD que comprime nao infla o resultado.
        byte[] data = new byte[Big];
        new Random().NextBytes(data);
        Marshal.Copy(data, 0, buf, Big);
        return buf;
    }

    // Sequencial com 8 requisicoes de 1 MB ao mesmo tempo (uma por thread). maxBlocks 0 = so o limite de tempo.
    static double Sequential(string path, long length, bool write, long maxBlocks) {
        long blocks = length / Big;
        long[] count = new long[2]; // [0] proximo bloco, [1] blocos concluidos
        Exception error = null;
        Thread[] threads = new Thread[Depth];
        Stopwatch sw = Stopwatch.StartNew();
        for (int t = 0; t < Depth; t++) {
            threads[t] = new Thread(delegate() {
                IntPtr buf = IntPtr.Zero;
                try {
                    buf = NewBuffer();
                    using (SafeFileHandle h = Open(path, 3, Direct)) {
                        while (error == null && sw.Elapsed.TotalSeconds < 5) {
                            long n = Interlocked.Increment(ref count[0]) - 1;
                            if (maxBlocks > 0 && n >= maxBlocks) break;
                            Seek(h, (n % blocks) * Big);
                            Move(h, buf, Big, write);
                            Interlocked.Increment(ref count[1]);
                        }
                    }
                } catch (Exception e) {
                    error = e;
                } finally {
                    if (buf != IntPtr.Zero) VirtualFree(buf, UIntPtr.Zero, 0x8000);
                }
            });
            threads[t].Start();
        }
        foreach (Thread thread in threads) thread.Join();
        sw.Stop();
        if (error != null) throw new Exception(error.Message);
        return MBs(count[1] * Big, sw);
    }

    // Log SMART do NVMe (pagina 02h) pelo proprio Windows, sem programa do fabricante.
    // Devolve null quando o driver nao repassa o pedido (RAID, alguns adaptadores USB).
    public static long[] NvmeHealth(int disk) {
        byte[] data = new byte[8 + 40 + 512];
        // PropertyId 50 (dados do protocolo), NVMe (3), log page (2), pagina 02h, dados apos 40 bytes, 512 bytes.
        int[] query = new int[] { 50, 0, 3, 2, 2, 0, 40, 512 };
        Buffer.BlockCopy(query, 0, data, 0, query.Length * 4);
        using (SafeFileHandle h = CreateFileW(@"\\.\PhysicalDrive" + disk, 0xC0000000, 3, IntPtr.Zero, 3, 0, IntPtr.Zero)) {
            if (h.IsInvalid) return null;
            int done;
            if (!DeviceIoControl(h, 0x002D1400, data, data.Length, data, data.Length, out done, IntPtr.Zero)) return null;
        }
        return ParseNvmeLog(data, 48);
    }

    // Devolve: desgaste (%), temperatura (C), horas ligado, erros de midia, alerta critico.
    public static long[] ParseNvmeLog(byte[] d, int start) {
        int kelvin = BitConverter.ToUInt16(d, start + 1);
        if (kelvin == 0) return null; // resposta vazia
        return new long[] {
            d[start + 5], kelvin - 273,
            BitConverter.ToInt64(d, start + 128), BitConverter.ToInt64(d, start + 160), d[start]
        };
    }

    static double Random4K(SafeFileHandle h, IntPtr buf, long length, bool write) {
        Random rnd = new Random();
        int blocks = (int)(length / Small);
        long total = 0;
        Stopwatch sw = Stopwatch.StartNew();
        while (sw.Elapsed.TotalSeconds < 3) {
            Seek(h, (long)rnd.Next(blocks) * Small);
            Move(h, buf, Small, write);
            total += Small;
        }
        sw.Stop();
        return MBs(total, sw);
    }

    // Devolve: leitura sequencial, escrita sequencial, leitura 4K, escrita 4K (MB/s).
    public static double[] Run(string path, int sizeMB) {
        IntPtr buf = NewBuffer();
        try {
            // CREATE_NEW; o 0x04000000 apaga o arquivo ao fechar, mesmo se a janela for fechada.
            using (SafeFileHandle h = Open(path, 1, Direct | 0x04000000)) {
                long length = 0;
                Stopwatch sw = Stopwatch.StartNew();
                // Primeiro cria o arquivo; a escrita so e medida depois, sobre ele.
                // Limite de 20 s para HD e pendrive lentos nao travarem o teste.
                for (int i = 0; i < sizeMB && sw.Elapsed.TotalSeconds < 20; i++) { Move(h, buf, Big, true); length += Big; }

                // Escrita limitada a 4 passadas, para nao gastar o SSD a toa.
                double seqWrite = Sequential(path, length, true, length / Big * 4);
                double seqRead = Sequential(path, length, false, 0);
                double rndRead = Random4K(h, buf, length, false);
                double rndWrite = Random4K(h, buf, length, true);
                return new double[] { seqRead, seqWrite, rndRead, rndWrite };
            }
        } finally {
            VirtualFree(buf, UIntPtr.Zero, 0x8000);
        }
    }
}
'@
}

# Unidade com letra e mais espaco livre no disco (ou $null).
function Get-ArtDiskVolume($disk) {
    $letters = @(Get-Partition -DiskNumber ([int]$disk.DeviceId) -ErrorAction SilentlyContinue | Where-Object { [char]::IsLetter([char]$_.DriveLetter) } | ForEach-Object { $_.DriveLetter })
    $vols = @(foreach ($l in $letters) { Get-Volume -DriveLetter $l -ErrorAction SilentlyContinue })
    $vols | Where-Object { $_.Size -gt 0 } | Sort-Object SizeRemaining -Descending | Select-Object -First 1
}

# Mostra a saude e devolve $false quando o Windows acusa problema no disco.
function Show-ArtDiskHealth($disk) {
    $good = ([string]$disk.HealthStatus -eq 'Healthy')
    if ($good) { Write-Ok 'Saude: o Windows informa o disco como saudavel' }
    else { Write-Warn2 ('Saude: ' + $disk.HealthStatus + ' (' + ($disk.OperationalStatus -join ', ') + '). Faca backup agora.') }

    # NVMe: o contador do Windows costuma devolver desgaste 0, entao le o SMART do proprio disco.
    $nvme = $null
    if ([string]$disk.BusType -eq 'NVMe') {
        try { Add-ArtDiskBenchType; $nvme = [ArtDiskBench]::NvmeHealth([int]$disk.DeviceId) } catch { $nvme = $null }
    }
    $rel = $disk | Get-StorageReliabilityCounter -ErrorAction SilentlyContinue
    $wear = $null; $temp = $null; $hours = $null; $errors = $null
    if ($nvme) {
        $wear, $temp, $hours, $errors = $nvme[0..3]
        if ($nvme[4] -ne 0) { $good = $false; Write-Warn2 'O SMART do disco acusa um alerta critico. Faca backup agora.' }
    } elseif ($rel) {
        $wear = $rel.Wear
        if ($rel.Temperature) { $temp = $rel.Temperature }
        if ($rel.PowerOnHours) { $hours = $rel.PowerOnHours }
        if ($null -ne $rel.ReadErrorsUncorrected -or $null -ne $rel.WriteErrorsUncorrected) {
            $errors = [int64]$rel.ReadErrorsUncorrected + [int64]$rel.WriteErrorsUncorrected
        }
    }

    if ($null -ne $wear) {
        $note = if ($nvme) { '' } else { ' - dado do Windows, pode nao ser exato' }
        Write-Line 'Vida util' ('' + [math]::Max(0, 100 - [int]$wear) + '% restante (desgaste ' + $wear + '%)' + $note)
        if ($wear -ge 80) { Write-Warn2 'Desgaste alto: planeje a troca.' }
    }
    if ($null -ne $temp) {
        Write-Line 'Temperatura' ('' + $temp + ' C')
        $max = if ([string]$disk.MediaType -eq 'HDD') { 55 } else { 70 }
        if ($temp -ge $max) { Write-Warn2 'Temperatura alta: confira a ventilacao.' }
    }
    if ($null -ne $hours) { Write-Line 'Horas ligado' $hours }
    if ($null -ne $errors) {
        Write-Line 'Erros sem correcao' $errors
        if ($errors -gt 0) { Write-Warn2 'Ha erros que o disco nao corrigiu: faca backup.' }
    }
    if ($null -eq $wear -and $null -eq $temp -and $null -eq $hours) { Write-Host '   Este disco nao informa desgaste, temperatura nem horas de uso.' -ForegroundColor Gray }
    return $good
}

function Test-ArtDiskSpeed($letter) {
    # Tamanho do teste: 1 GB, deixando sempre pelo menos 1 GB livre alem dele.
    $free = (Get-Volume -DriveLetter $letter).SizeRemaining
    $size = if ($free -ge 2GB) { 1024 } elseif ($free -ge 1280MB) { 256 } else { 0 }
    if (-not $size) { Write-Warn2 'Velocidade: pouco espaco livre (minimo 1,3 GB).'; return }
    $file = $letter + ':\ART_teste_' + [guid]::NewGuid().ToString('N') + '.tmp'
    Write-Host ('   Medindo a velocidade na unidade ' + $letter + ': (ate 1 minuto)...') -ForegroundColor Gray
    try {
        Add-ArtDiskBenchType
        $r = [ArtDiskBench]::Run($file, $size)
        Write-Line 'Sequencial Q8' ('leitura {0:N0} MB/s | escrita {1:N0} MB/s' -f $r[0], $r[1])
        Write-Line 'Aleatorio 4K Q1' ('leitura {0:N1} MB/s | escrita {1:N1} MB/s' -f $r[2], $r[3])
    } catch { Write-Warn2 ('Velocidade: nao foi possivel medir (' + $_.Exception.GetBaseException().Message + ').') }
}

function Show-DiskHealthSpeed {
    Write-Title 'SAUDE E VELOCIDADE DOS DISCOS'
    Write-Host '   Feche programas pesados para o resultado ser mais fiel.' -ForegroundColor Cyan
    $disks = @(Get-PhysicalDisk | Sort-Object { [int]$_.DeviceId })
    if (-not $disks.Count) { Write-Warn2 'O Windows nao listou nenhum disco.'; return }
    foreach ($d in $disks) {
        Write-Host ''
        Write-Host ('   Disco ' + $d.DeviceId + ': ' + $d.FriendlyName + ' | ' + $d.MediaType + ' | ' + $d.BusType + ' | ' + [math]::Round($d.Size / 1GB) + ' GB') -ForegroundColor Cyan
        if (-not (Show-ArtDiskHealth $d)) { Write-Warn2 'Velocidade: teste pulado para nao forcar um disco com problema.'; continue }
        $vol = Get-ArtDiskVolume $d
        if (-not $vol) { Write-Warn2 'Velocidade: disco sem unidade com letra (ou bloqueado), nao testado.'; continue }
        Test-ArtDiskSpeed ([string]$vol.DriveLetter)
    }
    Write-Host ''
    Write-Host '   Fim. Os arquivos de teste ja foram apagados.' -ForegroundColor Green
}
