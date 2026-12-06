# Quick Start: Running Ollama on Your NixOS Desktop
#
## Prerequisites (already done in your config)

1. **Ollama installed** via `environment.systemPackages` (see `config/ai.nix`)
2. **LXC support enabled** (optional but recommended for isolation)
3. **Nvidia drivers configured** (if you have an eGPU, see `hosts/nixos-brutuz/nvidia.nix`)

## Step 1: Start Ollama on Host (Simplest Approach)

```bash
# This runs Ollama directly as a systemd user service
systemctl --user start ollama
```

Ollama will automatically:
- Store models in `~/.ollama/models` (user home, not system paths)
- Listen on `http://localhost:11434`
- Use your Nvidia eGPU if available

## Step 2: Run Ollama Inside LXC Container (Advanced Isolation)

```bash
# Create container template from configuration file
sudo lxc-create -t ollama-brutuz -f /etc/lxc/ollama-brutuz.conf

# Start the container with GPU passthrough and memory limits
sudo nspawn --boot --unit=ollama-brutuz \
  --container=ollama-brutuz \
  --machine-config=/etc/lxc/ollama-brutuz.conf

# Run Ollama inside the container
systemctl --user start ollama
```

## Step 3: Use Ollama API from Your Agent Harness

```bash
# Test with curl
curl http://localhost:11434/api/tags

# Pull a model (e.g., llama3.2)
oclloama pull llama3.2
```

## Damage Control Features

- **Models in user home**: Stored in `~/.ollama/models` - can't escape your home directory
- **Memory limits**: LXC container capped at 12GB RAM by default (see `/etc/lxc/ollama-brutuz.conf`)
- **Process isolation**: Ollama runs inside a separate Linux namespace
- **Declarative configuration**: All settings defined in Nix files - can be disabled by commenting out imports

## Next Steps

1. Read `runtime-definitions.md` for advanced GPU passthrough and container customization
2. See `config/ai.nix` for main AI configuration
3. Check `hosts/nixos-brutuz/programs.nix` for per-host settings
4. Create your own agent harness using Ollama's REST API (see examples below)

## Example: Simple Python Agent Harness

```python
import requests

def run_agent(prompt, model="llama3.2"):
    url = "http://localhost:11434/api/generate"
    payload = {
        "model": model,
        "prompt": prompt,
        "stream": False
    }
    response = requests.post(url, json=payload)
    return response.json()["response"]

# Example usage
print(run_agent("Explain quantum computing in simple terms"))
```

This harness can be packaged in a Nix profile for declarative dependency management.
