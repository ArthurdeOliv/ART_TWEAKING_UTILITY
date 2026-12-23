# ===================== HISTORICO DOS NAVEGADORES (menu Limpeza, opcao 4) =====================
# Chrome, Edge e Brave guardam o historico em arquivos proprios. No Firefox o places.sqlite guarda
# tambem os favoritos, entao ele nao e apagado: so as visitas sao removidas, com o SQLite do Windows.

function Invoke-ArtSqlite([string]$Path, [string[]]$Sql) {
    if (-not ('ArtSqlite' -as [type])) {
        Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public static class ArtSqlite {
    [DllImport("winsqlite3")] public static extern int sqlite3_open_v2(byte[] file, out IntPtr db, int flags, IntPtr vfs);
    [DllImport("winsqlite3")] public static extern int sqlite3_exec(IntPtr db, byte[] sql, IntPtr cb, IntPtr arg, IntPtr err);
    [DllImport("winsqlite3")] public static extern int sqlite3_close(IntPtr db);
}
"@
    }
    $utf8 = [Text.Encoding]::UTF8
    $db = [IntPtr]::Zero
    try {
        # 2 = leitura e escrita, sem criar arquivo novo
        if ([ArtSqlite]::sqlite3_open_v2($utf8.GetBytes($Path + [char]0), [ref]$db, 2, [IntPtr]::Zero) -ne 0) { return $false }
        foreach ($q in $Sql) {
            if ([ArtSqlite]::sqlite3_exec($db, $utf8.GetBytes($q + [char]0), [IntPtr]::Zero, [IntPtr]::Zero, [IntPtr]::Zero) -ne 0) {
                [void][ArtSqlite]::sqlite3_exec($db, $utf8.GetBytes("ROLLBACK" + [char]0), [IntPtr]::Zero, [IntPtr]::Zero, [IntPtr]::Zero)
                return $false
            }
        }
        return $true
    } catch { return $false }
    finally { if ($db -ne [IntPtr]::Zero) { [void][ArtSqlite]::sqlite3_close($db) } }
}

function Clear-ArtFirefoxHistory([string]$Path) {
    # foreign_count maior que zero = favorito ou palavra-chave: o endereco fica.
    Invoke-ArtSqlite $Path @(
        'PRAGMA secure_delete = ON',
        'BEGIN',
        'DELETE FROM moz_historyvisits',
        'DELETE FROM moz_inputhistory',
        'DELETE FROM moz_places WHERE foreign_count = 0',
        'UPDATE moz_places SET visit_count = 0, last_visit_date = NULL',
        'DELETE FROM moz_origins WHERE id NOT IN (SELECT origin_id FROM moz_places WHERE origin_id IS NOT NULL)',
        'COMMIT')
}

function Clear-ArtBrowserHistory {
    Write-Title 'LIMPAR HISTORICO DOS NAVEGADORES'
    Write-Host '   Chrome, Edge, Brave e Firefox. Senhas, favoritos e logins sao mantidos.' -ForegroundColor Cyan
    Write-Host '   Nao ha como desfazer. Com a sincronizacao ligada, o historico pode voltar da nuvem.' -ForegroundColor Yellow
    Write-Host '   Feche os navegadores antes. Os que estiverem abertos serao pulados.' -ForegroundColor Yellow
    if ((Read-Host '   Digite S para apagar').Trim() -notmatch '^[Ss]$') { Write-Host '   Cancelado.' -ForegroundColor Yellow; return }
    $chromium = @(
        @{ Nome = 'Chrome'; Proc = 'chrome'; Dir = 'Google\Chrome\User Data' },
        @{ Nome = 'Edge'; Proc = 'msedge'; Dir = 'Microsoft\Edge\User Data' },
        @{ Nome = 'Brave'; Proc = 'brave'; Dir = 'BraveSoftware\Brave-Browser\User Data' })
    foreach ($b in $chromium) {
        $root = Join-Path $env:LOCALAPPDATA $b.Dir
        if (-not (Test-Path -LiteralPath $root)) { continue }
        if (Get-Process -Name $b.Proc -ErrorAction SilentlyContinue) { Write-Warn2 ($b.Nome + ' esta aberto (ou em segundo plano). Feche e tente de novo.'); continue }
        $fail = 0; $done = 0
        $perfis = @(Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -eq 'Default' -or $_.Name -like 'Profile *' })
        foreach ($p in $perfis) {
            foreach ($n in @('History', 'History-journal', 'Visited Links', 'Top Sites', 'Top Sites-journal')) {
                $file = Join-Path $p.FullName $n
                if (-not (Test-Path -LiteralPath $file)) { continue }
                try { Remove-Item -LiteralPath $file -Force -ErrorAction Stop; $done++ } catch { $fail++ }
            }
        }
        if ($fail) { Write-Warn2 ($b.Nome + ': alguns arquivos nao puderam ser apagados.') }
        elseif ($done) { Write-Ok ($b.Nome + ': historico apagado.') }
        else { Write-Ok ($b.Nome + ': nao havia historico.') }
    }
    $ff = Join-Path $env:APPDATA 'Mozilla\Firefox\Profiles'
    if (-not (Test-Path -LiteralPath $ff)) { return }
    if (Get-Process -Name 'firefox' -ErrorAction SilentlyContinue) { Write-Warn2 'Firefox esta aberto. Feche e tente de novo.'; return }
    foreach ($p in @(Get-ChildItem -LiteralPath $ff -Directory -ErrorAction SilentlyContinue)) {
        $db = Join-Path $p.FullName 'places.sqlite'
        if (-not (Test-Path -LiteralPath $db)) { continue }
        if (Clear-ArtFirefoxHistory $db) { Write-Ok ('Firefox (' + $p.Name + '): historico apagado.') }
        else { Write-Warn2 ('Firefox (' + $p.Name + '): nao foi possivel apagar.') }
    }
}

