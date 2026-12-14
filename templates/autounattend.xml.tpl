<?xml version="1.0" encoding="utf-8"?>
<!-- Modelo do ART. O gerador troca {{WINPE_EXTRA}}, {{OOBE_OPCOES}} e {{SCRIPT}} (este com escape de &, < e >). -->
<unattend xmlns="urn:schemas-microsoft-com:unattend" xmlns:wcm="http://schemas.microsoft.com/WMIConfig/2002/State">
  <settings pass="windowsPE">
    <component name="Microsoft-Windows-Setup" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS">
      <UserData>
        <ProductKey>
          <Key>00000-00000-00000-00000-00000</Key>
          <WillShowUI>Always</WillShowUI>
        </ProductKey>
        <AcceptEula>true</AcceptEula>
      </UserData>
      {{WINPE_EXTRA}}
    </component>
  </settings>
  <settings pass="specialize">
    <component name="Microsoft-Windows-Deployment" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS">
      <RunSynchronous>
        <RunSynchronousCommand wcm:action="add">
          <Order>1</Order>
          <Path>powershell.exe -NoProfile -Command "$d=New-Object Xml;$d.Load('C:\Windows\Panther\unattend.xml');iex $d.unattend.Extensions.Extract"</Path>
        </RunSynchronousCommand>
      </RunSynchronous>
    </component>
  </settings>
  <settings pass="oobeSystem">
    <component name="Microsoft-Windows-Shell-Setup" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS">
      {{OOBE_OPCOES}}
      <FirstLogonCommands>
        <SynchronousCommand wcm:action="add">
          <Order>1</Order>
          <CommandLine>powershell.exe -NoProfile -ExecutionPolicy Bypass -File C:\Windows\Setup\Scripts\art.ps1</CommandLine>
        </SynchronousCommand>
      </FirstLogonCommands>
    </component>
  </settings>
  <Extensions xmlns="urn:art-tweaking-utility">
    <Extract>
$p = 'C:\Windows\Setup\Scripts'
New-Item -ItemType Directory -Force -Path $p | Out-Null
Set-Content -LiteralPath "$p\art.ps1" -Value $d.unattend.Extensions.Script -Encoding UTF8
    </Extract>
    <Script>
{{SCRIPT}}
    </Script>
  </Extensions>
</unattend>
