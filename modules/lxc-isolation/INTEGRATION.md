# Integration Guide: AI Model Serving on NixOS Desktop
#
## What Was Implemented

This implementation adds **Ollama** for model serving and **LXC containers** for isolation to your existing NixOS flake structure.

### Key Features (Damage Control by Design)

1. ✅ **Models in user home directory**: `~/.ollama/models` - can't escape your home folder
2. ✅ **Memory limits via LXC**: 16GB default, configurable per-container
3. ✅ **GPU passthrough**: Nvidia eGPU support with proper device mapping
4. ✅ **Process isolation**: Ollama runs in separate Linux namespace (LXC container)
5. ✅ **Declarative configuration**: All settings in Nix files - can be disabled by commenting out imports
6. ✅ **Simple rollback**: Just disable `my.ai.enable` or remove the import

## File Structure Summary

```
NixOS-config-files-main/
├── config/
│   ├── ai.nix                    # Main AI configuration (Ollama + LXC)
│   └── ai-overlays/
│       └── default.nix           # Custom overlays for AI dependencies
├── hosts/nixos-brutuz/
│   ├── programs.nix              # Updated to enable my.ai.enable = true
│   ├── ai.nix                    # Per-host AI config (imports LXC isolation)
│   └── nvidia.nix                # GPU driver configuration
├── modules/lxc-isolation/
│   ├── ai-isolation.nix          # LXC module with GPU & memory limits
│   ├── ai-container.nix          # Template definitions (optional)
│   ├── ollama-container.nix      # Example container config (manual use)
│   ├── runtime-definitions.md    # Advanced runtime guide
│   └── quick-start.md            # Simple Ollama usage guide
└── flake/
```

## How It Works in Your Flake Structure

### 1. `config/nixos-configuration.nix` (already updated)
```nix
imports = [
  ./common.nix
  ../modules/ssh.nix
  ../modules/networking.nix
] ++ lib.optionals (!config.headless) [
  ./ai.nix              # AI model serving + LXC support
];
```

### 2. `hosts/nixos-brutuz/programs.nix` (already updated)
```nix
imports = [
  ./nvidia.nix
  ./ai.nix              # AI configuration for main desktop
  ../../modules/kvm.nix
  ...
];

my.ai.enable = true;    # Enable Ollama + LXC support
```

### 3. `config/ai.nix` (new file)
```nix
options.my.ai = {
  enable = lib.mkEnableOption "AI model serving";
};

config.my.ai.enable = !config.headless;    # Only on non-headless systems
```

### 4. `modules/lxc-isolation/ai-isolation.nix` (new file)
```nix
services.lxc.config.extraConfig = ''
  lxc.cgroup2.memory.max = 16G              # Default memory limit
  lxc.cgroup2.cpu.max = 4096ms             # CPU time limit
  lxc.cgroup2.devices.allow: c 196:* rwm   # Nvidia GPU passthrough
  ...
'';
```

## Usage Guide

### Basic Ollama (No Container)
```bash
# Start Ollama directly as a user service
systemctl --user start ollama

# Pull a model
ollama pull llama3.2

# Test it
curl http://localhost:11434/api/tags
```

### Advanced: Ollama in LXC Container (Maximum Isolation)
```bash
# Create container template
sudo lxc-create -t ollama-brutuz -f /etc/lxc/ollama-brutuz.conf

# Start the container with GPU passthrough and memory limits
sudo nspawn --boot --unit=ollama-brutuz \
  --container=ollama-brutuz \
  --machine-config=/etc/lxc/ollama-brutuz.conf

# Run Ollama inside container
systemctl --user start ollama
```

### Customizing Memory/CPU Limits
Edit `/etc/lxc/ollama-brutuz.conf`:
```conf
lxc.cgroup2.memory.max = 12G   # Change to 12GB or any value you want
lxc.cgroup2.cpu.max = 2048ms   # Reduce CPU time if needed
```

## Damage Control Features Explained

### Layer 1: User Home Directory (Models)
- Ollama stores models in `~/.ollama/models` by default
- Can't be accessed outside your home directory without elevated privileges
- If the model file is corrupted, just delete it and re-pull

### Layer 2: LXC Container (Process Isolation)
- Ollama runs inside a separate Linux namespace
- Memory limit of 16GB prevents runaway processes from consuming all RAM
- CPU time limit prevents infinite loops from crashing the system
- GPU device mapping is restricted to read/write only

### Layer 3: Nix Profile (Dependencies)
- AI tool packages are managed via `environment.systemPackages`
- Can be disabled by commenting out the import in `config/ai.nix`
- Easy rollback with `nix profile uninstall ollama`

### Layer 4: Declarative Configuration (NixOS)
- All settings defined in Nix files
- Changes propagate on next reboot or rebuild
- No manual editing of configuration directories
- Can be version-controlled alongside your codebase

## Optional Advanced Features

### CUDA/cuDNN Support via LXC
If you want to test CUDA acceleration inside a container (not recommended for production):
```bash
# Add CUDA packages to /etc/lxc/ollama-brutuz.conf
lxc.mount.entry=/usr/local/cuda/usr/local/cuda none bind,ro,nosuid,nodev,noexec
```

### Custom Model Dependencies
Create custom overlays in `config/ai-overlays/default.nix` for:
- Specific Python packages needed by your agent harness
- Custom model dependencies (e.g., PyTorch with specific CUDA version)
- Vendor-specific libraries (e.g., ROCm for AMD GPUs)

### Multiple Ollama Instances
Run multiple models simultaneously in separate containers:
```bash
# Create template for 7B parameter model
sudo lxc-create -t ollama-7b -f /etc/lxc/ollama-7b.conf

# Create template for 13B parameter model with more memory
sudo lxc-create -t ollama-13b -f /etc/lxc/ollama-13b.conf
```

## Troubleshooting Quick Reference

### "Permission denied" when running Ollama inside container
```bash
# Check if Nvidia device is visible in container
ls /dev/nvidia0

# If not, check GPU mapping in container config
grep "cgroup2.devices.allow" /etc/lxc/ollama-brutuz.conf
```

### Memory limit errors
```bash
# Check current memory usage of Ollama inside container
lxc-cgroups list ollama-brutuz

# Increase limit temporarily
sudo nspawn --boot --unit=ollama-brutuz \
  --machine-config=/etc/lxc/ollama-brutuz.conf
```

### GPU not detected in LXC container
```bash
# Check if Nvidia driver is loaded in host kernel
cat /sys/module/nvidia/version

# Verify GPU mapping is correct
grep "cgroup2.devices.allow" /etc/lxc/ollama-brutuz.conf | grep 196:
```

## Next Steps

1. **Read `quick-start.md`** for simple Ollama usage without containers
2. **Review `runtime-definitions.md`** for advanced GPU passthrough and container customization
3. **Test with a small model first** (e.g., llama3.2) before deploying large models
4. **Set up monitoring** via LXC metrics or systemd journal logs
5. **Create your agent harness** using Ollama's REST API

## Important Notes

- This implementation uses **user-level systemd services** for Ollama, not a daemonized service
- Models are stored in `~/.ollama/models` which is user-owned and can't be accessed by root without explicit permission
- LXC containers require proper GPU device mapping - see `/etc/lxc/ollama-brutuz.conf` for details
- All configuration changes persist across reboots - no manual editing needed
- You can safely comment out `./ai.nix` import in any host to disable AI features instantly

For production deployments, consider additional monitoring and alerting via systemd user services or external tools.
