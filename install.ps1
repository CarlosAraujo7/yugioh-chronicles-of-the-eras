# Yu-Gi-Oh! Chronicles of the Eras - installer
# Usage (PowerShell):  irm https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/install.ps1 | iex
# Portuguese version:  $lang = "pt"; irm https://raw.githubusercontent.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/main/install.ps1 | iex
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"   # makes Invoke-WebRequest much faster
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$ModUrl = "https://github.com/CarlosAraujo7/yugioh-chronicles-of-the-eras/releases/download/v1.1/YuGiOh_ChroniclesOfTheEras_v1.1.zip"
$YgoMasterUrl = "https://github.com/pixeltris/YgoMaster/releases/download/v1.81/YgoMaster-v1.81.zip"

# 1. Find Master Duel
$game = $null
foreach ($k in "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850",
               "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 1449850") {
    $p = (Get-ItemProperty $k -ErrorAction SilentlyContinue).InstallLocation
    if ($p -and (Test-Path (Join-Path $p "masterduel.exe"))) { $game = $p; break }
}
if (-not $game) {
    $steam = (Get-ItemProperty "HKCU:\Software\Valve\Steam" -ErrorAction SilentlyContinue).SteamPath
    $libs = @()
    if ($steam) {
        $libs += $steam
        $vdf = Join-Path $steam "steamapps\libraryfolders.vdf"
        if (Test-Path $vdf) { $libs += (Select-String -Path $vdf -Pattern '"path"\s+"([^"]+)"').Matches | ForEach-Object { $_.Groups[1].Value -replace '\\\\', '\' } }
    }
    $libs += "C:\Program Files (x86)\Steam"
    foreach ($l in $libs) {
        $p = Join-Path $l "steamapps\common\Yu-Gi-Oh!  Master Duel"
        if (Test-Path (Join-Path $p "masterduel.exe")) { $game = $p; break }
    }
}
if (-not $game) { Write-Host "Master Duel was not found. Install it through Steam and play it once." -ForegroundColor Red; return }
Write-Host "Master Duel: $game"

if (Get-Process masterduel, YgoMaster, YgoMasterClient -ErrorAction SilentlyContinue) {
    Write-Host "Close Master Duel / YgoMaster first, then run this again." -ForegroundColor Red; return
}

$ym = Join-Path $game "YgoMaster"
$tmp = Join-Path $env:TEMP "ChroniclesOfTheErasSetup"
New-Item -ItemType Directory -Force $tmp, $ym | Out-Null

# 2. YgoMaster 1.81 (only if it is not installed yet)
if (-not (Test-Path (Join-Path $ym "YgoMasterClient.exe"))) {
    Write-Host "Downloading YgoMaster 1.81..."
    Invoke-WebRequest $YgoMasterUrl -OutFile "$tmp\YgoMaster.zip"
    Expand-Archive "$tmp\YgoMaster.zip" "$tmp\ym" -Force
    $src = (Get-ChildItem "$tmp\ym" -Recurse -Filter YgoMasterClient.exe | Select-Object -First 1).DirectoryName
    Copy-Item "$src\*" $ym -Recurse -Force
}

# 3. Keep the original exes
foreach ($e in "YgoMaster.exe", "YgoMasterClient.exe") {
    if ((Test-Path "$ym\$e") -and -not (Test-Path "$ym\$e.original")) { Copy-Item "$ym\$e" "$ym\$e.original" }
}

# 4. The mod (1.1 GB)
Write-Host "Downloading Chronicles of the Eras (1.1 GB, this takes a while)..."
Invoke-WebRequest $ModUrl -OutFile "$tmp\Chronicles.zip"
Write-Host "Extracting..."
Expand-Archive "$tmp\Chronicles.zip" $ym -Force
Remove-Item "$tmp\Chronicles.zip", "$tmp\YgoMaster.zip" -ErrorAction SilentlyContinue

# 5. Desktop shortcut and start
$launcher = if ($lang -eq "pt") { "Jogar - Yu-Gi-Oh! Crônicas das Eras.cmd" } else { "Play - Yu-Gi-Oh! Chronicles of the Eras (English).cmd" }
$name = if ($lang -eq "pt") { "Yu-Gi-Oh! Crônicas das Eras" } else { "Yu-Gi-Oh! Chronicles of the Eras" }
$lnk = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path ([Environment]::GetFolderPath("Desktop")) "$name.lnk"))
$lnk.TargetPath = Join-Path $ym $launcher
$lnk.WorkingDirectory = $ym
$lnk.IconLocation = Join-Path $game "masterduel.exe"
$lnk.Save()
Write-Host "Done! A shortcut '$name' was created on your desktop." -ForegroundColor Green
Start-Process (Join-Path $ym $launcher) -WorkingDirectory $ym
