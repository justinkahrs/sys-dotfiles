# sys-dotfiles

Work/Sys-admin dotfiles managed across many machines.

## Quick Install

Paste this into your terminal to set everything up:

```bash
git clone https://github.com/justinkahrs/sys-dotfiles.git ~/.sys-dotfiles && ln -sf ~/.sys-dotfiles/.bashrc ~/.bashrc && source ~/.bashrc
```

## Recovery (Blow away and fix)

If things are broken, run this to reset to the latest remote state:

```bash
rm -rf ~/.sys-dotfiles && git clone https://github.com/justinkahrs/sys-dotfiles.git ~/.sys-dotfiles && ln -sf ~/.sys-dotfiles/.bashrc ~/.bashrc && source ~/.bashrc
```

## Setup (Manual)

1. Clone repo to `~/.sys-dotfiles`.
2. Create symlink for bashrc:

   ```bash
   ln -s ~/.sys-dotfiles/.bashrc ~/.bashrc
   ```

3. Source it:
   ```bash
   source ~/.bashrc
   ```

## Features

- **Auto-Update**: Pulls latest changes and auto-commits local changes every time a shell is opened.
- **Modular Utils**: Any `.sh` file in `utils/` is automatically sourced.
- **Shared Aliases**: Common git and system aliases pre-configured.
