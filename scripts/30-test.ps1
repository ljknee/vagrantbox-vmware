Write-Host "==> Running basic guest checks..." -ForegroundColor Cyan
# Ensure the VM is up
$vagrantStatus = vagrant status --machine-readable
if ($vagrantStatus -notmatch "state,running") {
  Write-Error "VM is not running. Start it with .\scripts\20-up.ps1"
  exit 1
}

# Run simple commands via vagrant ssh -c
vagrant ssh -c "uname -a" | Write-Host
vagrant ssh -c "ip -o -4 addr show | awk '{print $2,$4}'" | Write-Host
vagrant ssh -c "ls -la /vagrant | head -n 10" | Write-Host

Write-Host "==> Tests completed."
