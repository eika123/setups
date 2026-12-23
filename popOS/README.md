# Pop!_OS Workstation Setup (Ansible)

An idempotent Ansible playbook for setting up a sane Pop!_OS (Ubuntu/Debian) environment.

## Included
- **Base tools**: `build-essential`, `clang`, `clangd`, `pkg-config`, `libssl-dev`, `curl`, `git`, `ca-certificates`, `flatpak`, `util-linux-extra`
- **Rust & Cargo**: Installed via `rustup` with `~/.cargo/bin` added to `PATH`
- **Helix (`hx`)**: Installed from Flathub with a wrapper script in `~/bin/helix` (symlinked as `~/bin/hx`) and set as `EDITOR` / `VISUAL`
- **Containers**: `podman`, `docker.io`, and `docker-compose-v2` (with the `docker` service enabled and current user added to the `docker` group)
- **Command runner & CI/CD**: `just` and `wrkflw` (installed via `cargo`)
- **File & log viewers**: `bat` (standalone via `cargo`, leaving `cat` and `less` untouched), `tailspin` (`tspin`, via `cargo`), `tealdeer` (`tldr`, via `cargo`), and `git-delta` (`delta`, via `cargo`, wired up as Git's pager)
- **System updater**: `cargo-update` and `topgrade` (via `cargo`)
- **CLI Menu**: [menu](menu) symlinked to `~/bin/menu` — run `menu` anytime to see the installed tools and their availability
- **System tools**: `btop`, `ranger`, `imagemagick`, `ghostscript`, `fd-find`, `eza`, `fzf` (via `apt`, with `fd` symlinked in `~/bin` and `ls` aliased to `eza` interactively), `macchina` and `zoxide` (via `cargo`, with `zoxide` replacing `cd` interactively)
- **Python tooling**: `uv` (via the official installer, added to `~/.local/bin`)
- **Go**: Latest stable release from `go.dev` installed to `/usr/local/go`, plus `gopls` and `govulncheck` in `~/go/bin`
- **VS Code**: Installed from Microsoft's official `apt` repo, with Dev Containers (`ms-vscode-remote.remote-containers`), clangd (`llvm-vs-code-extensions.vscode-clangd`), and customizable `vscode_extensions`
- **Antigravity CLI (`agy`)**: Installed via the official `antigravity.google/cli/install.sh` installer
- **Nix**: Installed via the official multi-user daemon installer (`nixos.org/nix/install`)
- **Desktop apps**: Steam, Spotify, Google Chrome, and Discord (via Flathub)
- **Fish shell**: Installed from the official `ppa:fish-shell/release-4` PPA (as recommended on `fishshell.com`), with `fisher`, the `tide` v6 prompt, and `JetBrainsMono` + `Meslo` Nerd Fonts (`JetBrainsMono Nerd Font` set in VS Code's integrated terminal)
- **Shell config**: Automatically adds `PATH` entries and `EDITOR`/`VISUAL` to `~/.bashrc`, plus `~/.zshrc` and `~/.config/fish/config.fish` if `zsh` or `fish` are installed
- **COSMIC styling**: Sets crisp corner radii (`0 / 1 / 2 / 4 / 6 / 8` px) in `com.system76.CosmicTheme.Dark/v2/corner_radii` and `Dark.Builder/v2/corner_radii`

## Usage

Run the bootstrap script (installs Ansible and `community.general` if missing, then runs the playbook):

```bash
./bootstrap.sh
```

Any extra arguments are passed straight through to `ansible-playbook`, e.g.:

```bash
./bootstrap.sh --check
```

Or run Ansible directly if it's already installed:

```bash
ansible-playbook -i inventory.ini site.yml --ask-become-pass
```

## Customization
- Update `helix_version` in [site.yml](site.yml) if you want a newer release.
- Add more packages or dotfiles tasks to `site.yml` as needed.
