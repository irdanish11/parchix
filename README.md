# parchix

**Post-install setup for Arch-based Linux workstations used for development and machine learning.**

After a fresh install of Arch, Artix or Manjaro, parchix takes the machine to a ready-to-work desktop. It sets up an i3 tiling desktop, a zsh shell, everyday tools, developer tooling (Docker, AWS CLI, Terraform, kubectl), and Miniconda with ready-made Python environments for TensorFlow and PyTorch. Run it from an interactive menu or unattended. It is my own setup, kept as code so a new machine takes minutes rather than an afternoon.

> Status: personal project, used on my machines from 2022 to 2024. Written for Arch-based distributions (Arch, Artix, Manjaro).

## What it sets up

| Area | What gets installed or configured |
|---|---|
| **System** | Full system upgrade (`pacman -Syu`) and the [yay](https://github.com/Jguer/yay) AUR helper |
| **Desktop** | i3-gaps (rounded) with i3blocks, dmenu, kitty terminal, betterlockscreen, the ly display manager, wallpapers |
| **Shell** | zsh with Oh My Zsh, the powerlevel10k theme, autosuggestions, syntax highlighting and history substring search |
| **Files and media** | ranger (with image previews), cmus, mpv, zathura (PDF), yt-dlp |
| **Hardware utilities** | Bluetooth (blueman, bluez), display tools (arandr, xrandr), backlight control, redshift night light |
| **Developer tools** | VS Code, Docker (configured for non-root use), AWS CLI v2, Terraform, kubectl, minikube, Postman |
| **Python / ML** | Miniconda, plus five conda environments: general, TensorFlow CPU/GPU, PyTorch CPU/GPU (see below) |
| **Dotfiles** | Configs for i3blocks, kitty, ranger, mpv, cmus, neofetch, vim and zsh, copied into `~` |

## Quick start

```bash
git clone https://github.com/irdanish11/parchix.git
cd parchix

bash config.sh        # interactive menu: pick steps one at a time
# or
bash auto-config.sh   # unattended: runs all 8 steps in order
```

The menu in `config.sh` and the steps in `auto-config.sh`:

1. System upgrade
2. Install the yay AUR helper
3. Install packages (`scripts/packages.sh`)
4. Configure Docker for a non-root user
5. Install Oh My Zsh
6. Install zsh theme and plugins
7. Copy dotfiles and wallpapers into your home directory
8. Install Miniconda

Then build the Python environments:

```bash
bash build-pyenvs.sh  # menu: create a conda env, or install requirements into an existing one
```

> ⚠️ The scripts use `sudo` and install with `--noconfirm`. Read `scripts/packages.sh` first and remove anything you don't want. Step 7 overwrites your existing dotfiles.

## Python environments

Each environment pins Python 3.8 and installs a common data-science stack: NumPy, pandas, scikit-learn, Flask and more. The general and TensorFlow environments also include boto3 and the SageMaker SDK.

| Environment | File | Adds |
|---|---|---|
| `general` | `scripts/pyenvs/general.yaml` | The common stack only |
| `tf-cpu` | `scripts/pyenvs/tf-cpu.yaml` | TensorFlow, Keras |
| `tf-gpu` | `scripts/pyenvs/tf-gpu.yaml` | TensorFlow, Keras, CUDA toolkit 11.3 |
| `torch` | `scripts/pyenvs/torch-cpu.yaml` | PyTorch, torchvision |
| `torch-gpu` | `scripts/pyenvs/torch-gpu.yaml` | PyTorch, torchvision, CUDA toolkit 11.3 |

The versions date from 2022. Update the Python and CUDA versions to match your GPU driver before using the GPU environments.

## Extra scripts (not in the menu)

| Script | Purpose |
|---|---|
| `scripts/optional-packages.sh` | Heavier optional tools: JetBrains Toolbox, JDKs, MongoDB, PostgreSQL, VirtualBox, Vagrant, Azure CLI, Zotero and others |
| `scripts/github-ssh.sh` | Sets your git name and email, creates an ed25519 SSH key, adds it to the agent and copies the public key to the clipboard for GitHub |
| `copy-from-device.sh` | The reverse direction: copies my current dotfiles back into this repo. Paths are specific to my machine |
| `scripts/install-fonts.sh` | **Experimental, not working as written.** Meant to install the Meslo Nerd Font for powerlevel10k |

## Repository layout

```
parchix/
├── config.sh            # interactive setup menu
├── auto-config.sh       # unattended setup (all steps)
├── build-pyenvs.sh      # conda environment builder
├── copy-from-device.sh  # sync my dotfiles back into the repo
├── scripts/             # one script per step, plus pyenvs/ (conda env files and requirements)
└── home/                # dotfiles (.zshrc, .vimrc, .i3blocks.conf, .config/…) and wallpapers (bg/)
```

## Notes

- The wallpapers in `home/bg/` were collected from the web and remain their creators' work. They are included for personal convenience only.
- There is no automated testing. The scripts have been run on my own machines.

## Licence

MIT. See [LICENSE](LICENSE).
