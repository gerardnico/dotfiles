# Herdr configuration

## Steps

### Automatic

We added:

* [SSHD](../run_onchange_sshd_config.sh) on Wsl to start a SSHD daemon
* and the [Windows Ssh config](../run_onchange_ssh_windows_config.sh).

The corresponding public key for logging is in the [authorized_keys](authorized_keys). There are the public key of:

* the windows side (ie `pass ssh-x/wsl_id_rsa`) used by herdr-app
* the herdr mobile client

### Manual Windows Firewall

On a PowerShell admin console

```powershell
New-NetFirewallHyperVRule -Name "WSL-SSH" -DisplayName "WSL SSH" -Direction Inbound -VMCreatorId '{40E0AC32-46A5-438A-A0B2-2B479E8F2E90}' -Protocol TCP -LocalPorts 22 -Action Allow
New-NetFirewallRule -DisplayName "WSL SSH (LAN)" -Direction Inbound -Protocol TCP -LocalPort 22 -Action Allow -RemoteAddress LocalSubnet -Profile Private
```

### Herdr Auto-tab

See [](herdr-app-auto-tabs.md)
