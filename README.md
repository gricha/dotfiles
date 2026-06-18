# Dotfiles

Portable dotfiles for the core development environment.

The default install path is intentionally conservative: it links only missing
files and skips existing files that are not already managed by this repo.

## Install

```sh
make install-core
```

Focused targets are available for smaller changes:

```sh
make install-bin
make install-git
make install-zsh
make install-nvim
make install-agents
make install-openspec
```

## Idempotence

Install targets are safe to rerun. The `scripts/link` helper:

- creates parent directories as needed
- leaves an existing correct symlink alone
- skips existing files or symlinks that point somewhere else
- never deletes or overwrites existing local files

Machine-specific settings should live in local files such as
`~/.gitconfig.local` and `~/.zshrc.local`.
