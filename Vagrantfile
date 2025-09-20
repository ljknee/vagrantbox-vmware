# Vagrantfile for VMware Workstation Pro (Windows 11 host)
Vagrant.configure("2") do |config|
  # Use a box that provides a vmware_desktop build (Bento images do)
  config.vm.box = "bento/ubuntu-22.04"
  # config.vm.box_version = "202407.28.0" # optional pinning

  config.vm.hostname = "cloudnative-box"

  # Host-only private network (adjust IP if it clashes)
  config.vm.network :private_network, ip: "192.168.66.10"

  # Shared folder. Remove `type` to let plugin pick best default (HGFS).
  config.vm.synced_folder ".", "/vagrant"

  # Minimal provisioning
  config.vm.provision "shell", inline: <<-SHELL
    set -euxo pipefail
    if command -v apt-get >/dev/null 2>&1; then
      sudo apt-get update -y
      sudo apt-get install -y git curl
    fi
    echo "Hello from Vagrant on VMware!" | sudo tee /etc/motd
  SHELL

  # VMware provider specifics
  config.vm.provider "vmware_desktop" do |v|
    v.gui = false
    v.vmx["memsize"]  = "4096"   # RAM (MB)
    v.vmx["numvcpus"] = "2"      # vCPUs
    # v.vmx["vhv.enable"] = "TRUE" # nested virt (if running Docker/K8s in guest)
    # v.vmx["ethernet0.virtualDev"] = "vmxnet3"

    # Example: bridged networking (uncomment to use)
    # v.vmx["ethernet0.connectionType"] = "bridged"
  end
end
