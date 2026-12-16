# Moved

This repo is archived. These configs now live in [sifatul-stack](https://github.com/sifatulrabbi/sifatul-stack) (private) under `home/.config/nvim/ (linked whole)`, linked into `$HOME` by `sifatul-stack install`, and moved between Macs with `sifatul-stack save` and `sifatul-stack pull`.

---

# My Neovim configs

> Switched over to Neovim at November 20, 2023.

## Configs

- Basic keymaps.
- LSP with autoformatting.
- Common Git stuff.
- Color scheme.

## Requirements

Following dependencies are required for the config and the plugins to work.

- `ripgrep`
- `fd`
- `cmake` or `make`

```bash
# macos
brew install ripgrep fd cmake fzf

# arch
sudo pacman -S ripgrep fd xsel xclip fzf

# debian
sudo apt install ripgrep fd-find xsel xclip fzf
```
