# QA Workbench installer: irm https://raw.githubusercontent.com/mharcky05/qa-workbench-releases/main/install.ps1 | iex
# Downloads the latest release's setup .exe, checks its SHA-256 against the release's .sha256 file, then runs it.
# Read it first: it only talks to GitHub and runs the installer you would otherwise download by hand.
param(
  [string]$Api = "https://api.github.com/repos/mharcky05/qa-workbench-releases/releases/latest",
  [switch]$NoInstall # Download and check only.
)
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

try { $release = Invoke-RestMethod -Uri $Api -Headers @{ "User-Agent" = "qa-workbench-install" } }
catch { throw "No QA Workbench release could be found ($($_.Exception.Message)). A 404 means nothing is published yet: ask the owner to publish a release at https://github.com/mharcky05/qa-workbench-releases/releases. A name that cannot be resolved means no internet connection." }
$exe = $release.assets | Where-Object { $_.name -match '^QA-Workbench-Setup-[\d.]+\.exe$' } | Select-Object -First 1
$sum = $release.assets | Where-Object { $_.name -eq "$($exe.name).sha256" } | Select-Object -First 1
if (-not $exe -or -not $sum) { throw "The latest release has no installer and checksum. Download it by hand from the Releases page." }

$file = Join-Path $env:TEMP $exe.name
Write-Host "Downloading $($exe.name) ($($release.tag_name))..."
Invoke-WebRequest -Uri $exe.browser_download_url -OutFile $file -UseBasicParsing
Invoke-WebRequest -Uri $sum.browser_download_url -OutFile "$file.sha256" -UseBasicParsing
$expected = ((Get-Content "$file.sha256" -Raw) -split '\s+')[0].ToLower()
Remove-Item "$file.sha256" -Force
$actual = (Get-FileHash $file -Algorithm SHA256).Hash.ToLower()

if ($expected -notmatch '^[0-9a-f]{64}$' -or $actual -ne $expected) {
  Remove-Item $file -Force
  throw "Checksum mismatch: the download was deleted and nothing was installed."
}
Write-Host "Checksum OK: $actual"
if ($NoInstall) { Write-Host "Saved to $file"; return }

Write-Host "Starting the installer. Windows may show a SmartScreen warning: More info, then Run anyway."
Start-Process -FilePath $file -Wait
Remove-Item $file -Force
