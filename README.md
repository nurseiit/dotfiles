# dotfiles

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/).

## Apply

```sh
chezmoi init --apply https://github.com/nurseiit/dotfiles.git
```

## Daily use

```sh
chezmoi diff            # preview changes
chezmoi apply           # apply source state to $HOME
chezmoi edit --apply ~/.config/fish/config.fish
chezmoi cd              # open the source repo
```

## Notes

- Machine-specific and runtime files are excluded in `.chezmoiignore`.
- Do not store secrets in tracked files. Use `encrypted_` files with age or gpg.
