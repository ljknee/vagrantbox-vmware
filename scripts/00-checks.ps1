Param(
  [switch]$VerboseOutput
)

Write-Host "==> Checking installed versions..." -ForegroundColor Cyan
$vagrant = (vagrant --version) 2>$null
if (!$vagrant) { Write-Warning "Vagrant not found in PATH."; } else { Write-Host "Vagrant: $vagrant" }

$vmware = $null
try {
  $vmware = & "C:\Program Files (x86)\VMware\VMware Workstation\vmware.exe" -v 2>$null
} catch {}
if (!$vmware) {
  Write-Warning "VMware Workstation not found at default path. If installed elsewhere, ignore."
} else {
  Write-Host "VMware: $vmware"
}

Write-Host "`n==> Checking Vagrant VMware plugin..." -ForegroundColor Cyan
$plugins = vagrant plugin list
$hasPlugin = $plugins -match "vagrant-vmware-desktop"
if ($hasPlugin) { Write-Host "Plugin found: vagrant-vmware-desktop" } else { Write-Warning "Plugin not installed." }

Write-Host "`n==> Checking Vagrant VMware Utility service..." -ForegroundColor Cyan
$svc = Get-Service -Name "VagrantVMwareUtility" -ErrorAction SilentlyContinue
if ($svc) {
  Write-Host ("Service: {0} (Status: {1})" -f $svc.DisplayName, $svc.Status)
} else {
  Write-Warning "Vagrant VMware Utility service not found. Install the utility."
}
