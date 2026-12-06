# Runtime Definitions for Ollama in LXC Containers
#
# This file is NOT auto-imported into NixOS configuration.
# Instead, it provides instructions for manually creating and running AI workloads in isolated containers.
#
## Quick Start

1. **Create an LXC container template** (see below)
2. **Start the container** with GPU passthrough and memory limits
3. **Run Ollama inside** via systemd user service or manual command
4. **Set up model storage** in `~/.ollama/models` (user home by default)

## Creating an LXC Container Template

```bash
# Create a new container from template
sudo lxc-create -t ollama-brutuz -f /etc/lxc/ollama-brutuz.conf
```

This creates `/var/lib/lxc/ollama-brutuz/` with the proper GPU device mapping.

## Container Configuration File (`/etc/lxc/ollama-brutuz.conf`)

```conf
# Ollama LXC container for Nvidia eGPU (nixos-brutuz)
config.lxc {
  # Limit memory to 12GB by default (enough for most models)
  lxc.memory.max = 12G
  
  # Set CPU limit to prevent runaway processes
  lxc.cgroup2.cpu.max = 4096ms
  
  # Enable GPU device passthrough for Nvidia eGPU
  lxc.cgroup2.devices.allow: c 196:* rwm
  
  # Mount host's Ollama socket (if running outside container)
  lxc.mount.entry=/var/run/ollama /var/run/ollama none bind,ro,nosuid,nodev,noexec
  
  # Mount models from user home directory
  lxc.mount.entry=${HOME}/.ollama/models /models none bind,rw,nosuid,nodev,noexec
  
  # Drop unnecessary capabilities for damage control
  lxc.cap.drop = CAP_NET_RAW CAP_DAC_OVERRIDE CAP_SETUID_CAP CAP_SETPCAP
  
  # Set container user to your NixOS user (or root)
  lxc.user = ${HOME##*/}
  lxc.group = ${HOME##*/}
}
```

**Important notes:**
- The `lxc.cgroup2.devices.allow: c 196:* rwm` line enables Nvidia GPU access inside the container.
- Memory and CPU limits are crucial for damage control - if Ollama crashes, it can't consume all your RAM/CPU.
- Models stored in `${HOME}/.ollama/models` stay within your user home directory (not system paths).

## Starting the Container

```bash
# Start the container with GPU passthrough
sudo nspawn --boot --unit=ollama-brutuz \
  --container=ollama-brutuz \
  --machine-config=/etc/lxc/ollama-brutuz.conf
```

This boots a full LXC instance (not just a user session) with GPU access and memory limits.

## Running Ollama Inside the Container

You have two options:

### Option A: Run Ollama as a systemd service inside container
```bash
# Create a systemd user service file at /etc/systemd/user/ollama.service
cat > /etc/systemd/user/ollama.service <<'EOF'
[Unit]
Description=Ollama AI Model Server
After=network.target

[Service]
Type=simple
User=${HOME##*/}
Group=${HOME##*/}
ExecStart=/nix/store/<path-to-ollama>/bin/ollama serve
Restart=on-failure
RestartSec=5s
WorkingDirectory=${HOME}/.ollama

[Install]
WantedBy=default.target
EOF

# Reload systemd and start the service
systemctl --user daemon-reload
systemctl --user start ollama
```

### Option B: Run Ollama manually inside container
```bash
# SSH into the running container (if you need to debug)
sudo nspawn --boot --unit=ollama-brutuz \
  --container=ollama-brutuz \
  --machine-config=/etc/lxc/ollama-brutuz.conf

# Inside the container, run Ollama directly
export OLLAMA_ORIGINS="http://localhost:11434"
nix-shell -p ollama -i bash
ollama serve
```

## GPU Passthrough Troubleshooting

If you see "permission denied" when running Ollama inside container:

```bash
# Check if nvidia modules are loaded in host kernel
cat /sys/module/nvidia/parameters/nvreg

# Mount the Nvidia device manually (if needed)
mount -t devtmpfs devtmpfs /dev/nvidia0 -o bind,optional,nosuid,noexec,nodev
```

## Advanced: Running Ollama Outside Container with Model Isolation

If you prefer NOT to run Ollama inside a container, but still want model isolation:

```bash
# Create a dedicated user directory for models
mkdir -p ~/.ollama/models
chmod 700 ~/.ollama/models
chown ${HOME##*/}:${HOME##*/} ~/.ollama/models

# Run Ollama as a regular systemd service (not inside container)
sudo systemctl enable --now ollama.service
```

In this case, the damage control relies on:
- **Filesystem isolation**: Models in `~/.ollama/` can't be accessed by other users
- **User-level execution**: Ollama runs as your user, not root
- **Nix profiles for dependencies**: AI tools are managed declaratively via Nix

## Cleaning Up

```bash
# Stop the container gracefully
sudo nspawn --stop ollama-brutuz

# Remove the LXC instance (keeps template)
sudo rm -rf /var/lib/lxc/ollama-brutuz/

# Delete the systemd user service
cd ~
systemctl --user disable --now ollama
```

## Next Steps

For advanced GPU acceleration and model serving, see:
- `config/ai.nix` - Main AI configuration with Ollama overlay
- `hosts/nixos-brutuz/nvidia.nix` - Nvidia eGPU driver configuration
- `modules/lxc-isolation/ai-isolation.nix` - LXC module for resource limits

For testing crash scenarios or GPU memory limits, consider:
- Running multiple containers with different model sizes (e.g., 7B vs 13B parameter models)
- Setting up monitoring via lxcfs and cgroups v2 metrics
- Using `journalctl -u ollama-brutuz` to debug issues
