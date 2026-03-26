# Neovim IDE Configuration (Agent-Ready)

## Objective
Deploy a pre-configured, Python-optimized Neovim IDE on an Ubuntu system.

## Repository Contents (Metadata)
- `init.lua`: Core Neovim configuration (Lazy.nvim, Pyright, Treesitter, Catppuccin).
- `setup.sh`: Bash script to install system-level dependencies and Neovim v0.10.4.
- `pyrightconfig.json`: Pre-configured LSP settings for virtual environment resolution.

## Agent Execution Instructions
To replicate this environment, execute the following sequence:

1. **System Provisioning**:
   Run the bootstrap script to install Neovim and binary dependencies (ripgrep, fd, etc.):
   ```bash
   chmod +x setup.sh && ./setup.sh
   ```

2. **Configuration Deployment**:
   Ensure `init.lua` is placed in `~/.config/nvim/init.lua`. (The `setup.sh` script handles this if run from this directory).

3. **Plugin Synchronization**:
   Run Neovim in headless mode to trigger the Lazy.nvim sync and Treesitter parser installations:
   ```bash
   nvim --headless "+Lazy! sync" +qa
   ```

## Key Configuration Reference
- **Neovim Version**: v0.10.4 (AppImage).
- **LSP**: `pyright` (manual setup via Mason).
- **Venv Management**: `swenv.nvim` (Shortcut: `<C-v>`).
- **Critical Shortcuts**:
  - `F12` / `gd`: Go to Definition.
  - `<Leader>ff`: Telescope Find Files.
  - `<Leader>xx`: Trouble (Diagnostic Panel).

## Post-Setup Validation
To verify the installation is correct, run:
```bash
nvim --headless -c "lua print(vim.version().minor >= 10)" -c "qa!"
```
Check if `LSP Clients: 1` appears when editing a `.py` file.
