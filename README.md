# Dotfiles

Personal dotfiles for macOS and Linux, managed with
[GNU Stow](https://www.gnu.org/software/stow/). The current development workflow
centers on Herdr, OMP, and Neovim.

The standalone `tmux` and `sesh` dotfiles remain available for existing setups,
but are no longer maintained. This status applies to these configurations, not
the upstream tools or the separate `herdr-sesh` plugin.

## Getting started

Install Git and GNU Stow with your platform's package manager, then clone this
repository:

```bash
git clone https://github.com/franckdelage/dotfiles.git ~/dotfiles
cd ~/dotfiles/packages
```

Stow creates symlinks from the selected package directories into `$HOME`; it does
not install software or plugins. See [software.md](software.md) for the software
inventory and the [Herdr plugin notes](packages/herdr/.config/herdr/plugins.md)
for plugins used by this setup.

From `packages/`, preview the packages you want, inspect the proposed changes,
then activate them:

```bash
stow --target="$HOME" --no --verbose zsh nvim herdr herdr-nvim
stow --target="$HOME" zsh nvim herdr herdr-nvim
```

Select packages explicitly for each machine. GNU Stow does not check platform
compatibility: `macos-aerospace` and `macos-karabiner` are for macOS, while
`omarchy-hyprland` and `omarchy-shell` are personal overrides for Omarchy Linux.
Other Linux systems should not enable the Omarchy packages. The `omarchy-hyprland`
package includes `bindings.lua`, including a Screens-managed block, so Stow
will try to link it into `~/.config/hypr/`. An existing local `bindings.lua`
may conflict; if linked, a later Screens update may modify the repository file
or replace the link. Preview and resolve conflicts without overwriting local
settings. `monitors.lua` is not included in the package; the baselines in
`archive/omarchy-hyprland/` are not deployed.

## Managing configurations

Run these commands from `~/dotfiles/packages`. For ordinary packages, preview,
activate, or remove their links as needed:

```bash
stow --target="$HOME" --no --verbose nvim
stow --target="$HOME" nvim
stow --target="$HOME" --no --verbose --delete nvim
stow --target="$HOME" --delete nvim
```

For `omp`, keep files individually linked and exclude the local lock file on
every operation:

```bash
stow --target="$HOME" --no-folding --ignore='config\.yml\.lock$' --no --verbose omp
stow --target="$HOME" --no-folding --ignore='config\.yml\.lock$' omp
stow --target="$HOME" --no-folding --ignore='config\.yml\.lock$' --no --verbose --delete omp
stow --target="$HOME" --no-folding --ignore='config\.yml\.lock$' --delete omp
```

For the legacy `sesh` configuration, use `--no-folding` on every operation;
its `.stow-local-ignore` excludes the machine-local `sesh.toml`:

```bash
stow --target="$HOME" --no-folding --no --verbose sesh
stow --target="$HOME" --no-folding sesh
stow --target="$HOME" --no-folding --no --verbose --delete sesh
stow --target="$HOME" --no-folding --delete sesh
```

Stow can link a whole directory when its target is absent, or link its contents
when the target already exists. Preview carefully, especially if target
directories are already symlinks: Stow may need to unfold an existing directory
link to share it between packages. Resolve conflicts deliberately; back up and
inspect existing files and links before making changes. Never blindly remove
real configuration directories or machine-local files.

Stow does not migrate links from an older repository layout. When changing an
existing setup, back up the active configuration and identify any old links
before removing or replacing them manually. Preview each intended package before
activation; activating a package selects its full managed contents, not just
files previously linked.

## Stow packages

These are configuration packages, not a list of installed programs:

| Packages | Configuration |
| --- | --- |
| `zsh`, `starship`, `atuin` | Shell, prompt, and history |
| `herdr`, `herdr-nvim` | Terminal multiplexer and Neovim integration |
| `omp`, `opencode` | Coding agents |
| `nvim` | Neovim editor |
| `ghostty`, `wezterm` | Terminal emulators |
| `gh-dash`, `lazygit` | GitHub dashboard and Git interface |
| `bat`, `markdownlint` | Syntax highlighting and Markdown linting |
| `ranger`, `yazi` | File managers |
| `tmux`, `sesh` | Legacy configurations; no longer maintained |
| `macos-aerospace`, `macos-karabiner` | macOS window and keyboard configuration |
| `omarchy-hyprland`, `omarchy-shell` | Omarchy-only personal overrides |

Each package mirrors the desired paths under `$HOME`. Repository assets outside
`packages/`, including archives, keyboard assets, and tests, are not deployed
by the commands above.

## Editing and adding configurations

Edit tracked files through their repository paths or their home-directory
symlinks, for example `~/.zshrc`, `~/.config/nvim/init.lua`, or
`~/.omp/agent/config.yml`. Changes through a symlink modify the repository file.
Machine-specific settings such as `~/.zshrc.local`, Sesh's active `sesh.toml`,
and OMP runtime state remain local.

For a new configuration, create a package directory under `packages/` and mirror
its intended home-relative layout. For example,
`packages/ghostty/.config/ghostty/config` corresponds to
`~/.config/ghostty/config`. Preview and activate the package with Stow as above,
and document any platform-specific requirements.

## Configuration highlights

- **Zsh** uses modular configuration, Oh-My-Zsh, vi keybindings, and FZF.
  NVM loads lazily and follows `.nvmrc`; pyenv and rbenv provide Python and Ruby
  version management.
- **Neovim** uses lazy.nvim, LSP, Treesitter, and DAP. Herdr-Nvim provides a
  sidebar and file picker; its plugin is installed separately.
- **Herdr and OMP** organize terminal and coding-agent workflows. The `omp`
  package supplies agent configuration and keybindings.
- **gh-dash** shortcuts `Alt+c` and `Alt+t` open code review and Actions in a
  Herdr tab when `herdr` and `jq` are available. Legacy tmux bindings `C` and
  `T` remain available.
- **Catppuccin** themes several tools, including Starship, Bat, Atuin, and Yazi.

## License

Personal dotfiles - feel free to use as reference or starting point.
