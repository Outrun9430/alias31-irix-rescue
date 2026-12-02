<#
Sets up the GXemul Personal IRIS 4D/20 with the installed IRIX 3.3.1 + Alias 3.1 disk
and all fixed IRIX 3.3 and Alias tapes, on Windows 10/11 (x86-64).

Run from inside a clone of this repository, in PowerShell:
    powershell -ExecutionPolicy Bypass -File .\setup_windows.ps1            (installs to %USERPROFILE%\IRIX)
    powershell -ExecutionPolicy Bypass -File .\setup_windows.ps1 -Dest D:\IRIX

It downloads the official Windows build of the GXemul fork (rpajarola/gxemul v1.0.36,
gxemul.exe + SDL2.dll, checksum-verified), so nothing needs to be compiled.
#>
param([string]$Dest = (Join-Path $env:USERPROFILE 'IRIX'))
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # Invoke-WebRequest is very slow with the progress bar
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Repo = $PSScriptRoot
$Downloads = Join-Path $Repo 'downloads'
if (-not (Test-Path (Join-Path $Downloads 'irix331_ip6_alias31_disk.img.gz'))) {
    throw "Run this script from inside the alias31-irix-rescue repository (downloads\ not found next to it)."
}
$GxVersion = '1.0.36'
$GxZipUrl  = "https://github.com/rpajarola/gxemul/releases/download/v$GxVersion/gxemul-rp-$GxVersion-windows-x86_64.zip"
$GxZipSha  = '81543cb318d90e5719f83bb371dca8c5b3aee24993d03e0c0cc141d6b01f5594'

New-Item -ItemType Directory -Force -Path $Dest, (Join-Path $Dest 'tapes') | Out-Null
$Dest = (Resolve-Path $Dest).Path
Write-Host "Setting up in $Dest"

# 1. The emulator
$GxDir = Join-Path $Dest 'gxemul'
$GxExe = Join-Path $GxDir 'gxemul.exe'
if (-not (Test-Path $GxExe)) {
    $zip = Join-Path $Dest 'gxemul-windows.zip'
    Write-Host "Downloading GXemul $GxVersion for Windows..."
    Invoke-WebRequest -Uri $GxZipUrl -OutFile $zip -UseBasicParsing
    $sha = (Get-FileHash -Algorithm SHA256 $zip).Hash.ToLower()
    if ($sha -ne $GxZipSha) { Remove-Item $zip; throw "GXemul download checksum mismatch ($sha)" }
    $tmp = Join-Path $Dest 'gxemul-unzip'
    Expand-Archive -Path $zip -DestinationPath $tmp -Force
    $inner = Get-ChildItem $tmp -Directory | Select-Object -First 1
    if (Test-Path $GxDir) { Remove-Item -Recurse -Force $GxDir }
    Move-Item $inner.FullName $GxDir
    Remove-Item -Recurse -Force $tmp, $zip
}

# 2. PROM and NVRAM (the .tar.gz also holds Linux/macOS helper scripts, not used here)
$cfgTmp = Join-Path $Dest 'vm-config-unpack'
New-Item -ItemType Directory -Force -Path $cfgTmp | Out-Null
tar -xzf (Join-Path $Downloads 'irix_vm_config.tar.gz') -C $cfgTmp
if ($LASTEXITCODE -ne 0) { throw "tar failed to unpack irix_vm_config.tar.gz" }
Copy-Item (Join-Path $cfgTmp 'vm/ip6prom.bin') $Dest -Force
if (-not (Test-Path (Join-Path $Dest 'nvram.bin'))) { Copy-Item (Join-Path $cfgTmp 'vm/nvram.bin') $Dest }
Remove-Item -Recurse -Force $cfgTmp

# 3. The installed disk (never overwrite an existing one: it holds your changes)
$Disk = Join-Path $Dest 'irix.img'
if (-not (Test-Path $Disk)) {
    Write-Host 'Unpacking the installed IRIX 3.3.1 + Alias 3.1 disk (1000 MB)...'
    $in  = [IO.File]::OpenRead((Join-Path $Downloads 'irix331_ip6_alias31_disk.img.gz'))
    $gz  = New-Object IO.Compression.GZipStream($in, [IO.Compression.CompressionMode]::Decompress)
    $out = [IO.File]::Create($Disk)
    try { $gz.CopyTo($out, 1MB) } finally { $out.Close(); $gz.Close(); $in.Close() }
} else {
    Write-Host 'irix.img already exists, keeping it.'
}

# 4. Tapes
Copy-Item (Join-Path $Downloads 'irix33_tapes/*.tap') (Join-Path $Dest 'tapes') -Force
Copy-Item (Join-Path $Downloads 'alias_tapes/*.tap')  (Join-Path $Dest 'tapes') -Force

# 5. Machine configuration (UTF-8 without a byte order mark)
$json = @'
{
  "gxemul": 1,
  "name": "Personal IRIS 4D/20 - IRIX 3.3.1 + Alias 3.1",
  "machine": { "type": "sgi", "model": "ip6", "memory_mb": 16 },
  "boot": { "prom_emulation": false, "rom": "ip6prom.bin", "nvram": "nvram.bin" },
  "drives": [ { "file": "irix.img", "kind": "disk", "id": 1 },
              { "file": "tapes/alias31_software.tap", "kind": "tape", "id": 7 } ],
  "display": { "enabled": true }
}
'@
$utf8 = New-Object Text.UTF8Encoding($false)
[IO.File]::WriteAllText((Join-Path $Dest 'machine.json'), ($json -replace "`r?`n", "`r`n"), $utf8)

# 6. Launchers
$runCmd = @'
@echo off
rem Starts the Personal IRIS. Serial ports: telnet localhost 4000 (and 4001).
rem Control socket on 127.0.0.1:7777, used by load-tape.cmd.
cd /d "%~dp0"
"%~dp0gxemul\gxemul.exe" --control tcp:7777 machine.json
'@
$loadCmd = @'
@echo off
rem Puts another tape in the drive (SCSI ID 7) while the emulator runs.
rem   load-tape eoe1       load-tape alias31_sdl_tutorials
rem (The emulator window's Media menu can do the same.)
if "%~1"=="" (
  echo Usage: load-tape NAME
  echo Tapes:
  for %%f in ("%~dp0tapes\*.tap") do echo   %%~nf
  exit /b 1
)
if not exist "%~dp0tapes\%~1.tap" ( echo No such tape: tapes\%~1.tap & exit /b 1 )
cd /d "%~dp0"
"%~dp0gxemul\gxemul.exe" --ctl tcp:7777 raw "media eject scsi7" >nul
"%~dp0gxemul\gxemul.exe" --ctl tcp:7777 raw "media load scsi7 tapes/%~1.tap"
'@
[IO.File]::WriteAllText((Join-Path $Dest 'run.cmd'),       ($runCmd  -replace "`r?`n", "`r`n"), [Text.Encoding]::ASCII)
[IO.File]::WriteAllText((Join-Path $Dest 'load-tape.cmd'), ($loadCmd -replace "`r?`n", "`r`n"), [Text.Encoding]::ASCII)

# 7. Desktop shortcut (Windows only)
if ($env:OS -eq 'Windows_NT') {
    try {
        $desk = [Environment]::GetFolderPath('Desktop')
        $sc = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $desk 'IRIX 3.3.1 - Alias 3.1.lnk'))
        $sc.TargetPath = Join-Path $Dest 'run.cmd'
        $sc.WorkingDirectory = $Dest
        $sc.IconLocation = "$GxExe,0"
        $sc.Save()
        Write-Host 'Added a desktop shortcut: "IRIX 3.3.1 - Alias 3.1".'
    } catch { Write-Host "(Could not create a desktop shortcut: $($_.Exception.Message))" }
}

Write-Host @"

Done: $Dest
  run.cmd              start the Personal IRIS (or use the desktop shortcut)
  load-tape.cmd NAME   change tapes while it runs, e.g.  load-tape eoe1
Log in as root or a3demo (no password).
Shut IRIX down before closing the window:  /etc/shutdown -y -g0 -i0  (as root).
"@
