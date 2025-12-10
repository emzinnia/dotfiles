# dotfiles
🧤emma's random config files

## Quick Start

```bash
# Initialize configuration (auto-creates config.toml from template)
bin/config list

# View all configuration variables
bin/config list

# Get a specific variable
bin/config get CODE_FOLDER

# Set a variable
bin/config set CODE_FOLDER ~/Development

# Edit config in your preferred editor
bin/config edit

# Validate your configuration
bin/config validate

# Export variables to your shell (add to .zshrc or .bashrc)
eval "$(bin/config export)"
```

## Configuration Management

This dotfiles repo uses a TOML-based configuration system to manage variables across all scripts and tools.

### Configuration Variables

- `CODE_FOLDER` - Main directory where code projects are stored
- `DOTFILES_DIR` - Path to this dotfiles repository (auto-detected)
- `EDITOR` - Your preferred text editor
- `SHELL_TYPE` - Your shell (zsh, bash, fish, etc.)

### Usage

**List all variables:**
```bash
bin/config list
```

**Get a specific value:**
```bash
bin/config get CODE_FOLDER
# Output: /Users/emma/Code
```

**Set a value:**
```bash
bin/config set CODE_FOLDER ~/Projects
```

**Edit configuration file:**
```bash
bin/config edit
```

**Export to shell environment:**
```bash
# Add to your ~/.zshrc or ~/.bashrc
eval "$(bin/config export)"
```

**Validate configuration:**
```bash
bin/config validate
```

### Configuration File

The configuration is stored in `config.toml` (gitignored). On first run, it's automatically created from `config.toml.example` with sensible defaults.

To customize your configuration:
1. Run `bin/config edit` to open the config file
2. Or use `bin/config set KEY VALUE` to update individual values
3. Run `bin/config validate` to check everything is correct
