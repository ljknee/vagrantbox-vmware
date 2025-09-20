# Vagrant + VMware Workstation Pro on Windows 11 — Starter

Spin up an Ubuntu 22.04 VM using **Vagrant** with the **VMware Workstation Pro** provider on **Windows 11**.

## Why this repo?
- Clean, reproducible bootstrap for labs/dev.
- Works with the **open‑sourced** `vagrant-vmware-desktop` provider.
- Includes quick **PowerShell scripts** to install, verify, bring up, test, and destroy.

## Prerequisites (Windows 11)
1. **VMware Workstation Pro** installed.
2. **Vagrant** (latest) — https://developer.hashicorp.com/vagrant/downloads
3. **Vagrant VMware Utility** (Windows installer) — install and ensure the Windows service is running.
4. (Optional) **Git** for cloning this repo.

> Note: The Vagrant VMware provider plugin is open‑sourced (MPL-2.0). No license key required. Just install/update the plugin.

## Quick start
```powershell
# From a PowerShell terminal in this folder
.\scripts\00-checks.ps1          # show versions & utility status
.\scripts\10-install-plugin.ps1  # install/update vagrant-vmware-desktop
.\scripts\20-up.ps1              # vagrant up --provider=vmware_desktop
.\scripts\30-test.ps1            # run simple guest checks via vagrant ssh
# ... do your work ...
.\scripts\40-destroy.ps1         # tear everything down
```

## Network
The VM is configured with a **host-only** private IP `192.168.66.10` by default. Adjust it in `Vagrantfile` if it clashes.
- For bridged networking, see the commented example in the `Vagrantfile`.

## Files
- `Vagrantfile` — VMware provider, Ubuntu 22.04 (Bento) box, basic provisioning.
- `scripts/00-checks.ps1` — prints versions, plugin and utility status.
- `scripts/10-install-plugin.ps1` — installs/updates the VMware provider plugin.
- `scripts/20-up.ps1` — boots the VM using the VMware provider.
- `scripts/30-test.ps1` — verifies guest is reachable and synced folder is present.
- `scripts/40-destroy.ps1` — destroys the VM.
- `.gitignore` — ignores `.vagrant/` and logs.

## Troubleshooting
- If `vagrant up` complains about **provider or utility**:
  - Run `vagrant plugin update vagrant-vmware-desktop`.
  - Ensure Windows service **"Vagrant VMware Utility"** is `Running` (Services.msc).
- Use boxes that contain a **vmware_desktop** build, e.g. `bento/ubuntu-22.04`.
- Enable GUI by setting `v.gui = true` in the provider block and `vagrant reload`.

## License
You can use this template for personal or commercial projects. Add your own LICENSE if needed.
