# Software inventory

This is the software used by the current Herdr, OMP, and Neovim workflow and by its optional features. Installing software is separate from activating its configuration with Stow: a Stow package does not install its application or plugins. Choose the tools and platform-specific components that apply to each machine.

## Core workflow

- **Git** and **GNU Stow** for version control and configuration links.
- **Zsh**, **Herdr**, **OMP**, and **Neovim 0.12 or newer**.
- **Ghostty or WezTerm** as the terminal, with **JetBrainsMono Nerd Font** for icons and glyphs.
- Neovim's normal editing path also needs **make**, **unzip**, **curl**, **tar**, the **tree-sitter CLI**, **ripgrep** (`rg`), and **fd**. Some may already be provided by the operating system.
- **Node.js** and **Yarn**, plus **prettierd or Prettier**, are needed for the Neovim workflow; see the JavaScript section below. Some configured filetypes specifically use prettierd.

## Shell and terminal tools

- **Starship**, **Atuin**, **fzf**, **eza**, **bat**, **zoxide**, **Yazi**, **delta**, and **jq** support the configured shell, navigation, history, file browsing, Git diffs, and integrations. `jq` is also needed for the gh-dash Herdr shortcuts.
- **Zinit** manages the configured Zsh plugins and Oh My Zsh snippets; the shell configuration bootstraps Zinit with Git if it is absent. It loads syntax highlighting, completions, autosuggestions, fzf-tab, and Atuin's integration when Atuin is available, as well as the Git, vi-mode, colorize, and command-not-found snippets. These are not separate system packages to install individually.
- **fzf-git.sh** is optional: the shell sources it when it is present at `~/fzf-git.sh/fzf-git.sh`.
- **dig** is useful for DNS lookups. Install it only if needed and not already available through the OS or its DNS utilities.
- Clipboard integration depends on the platform: macOS supplies `pbcopy`/`pbpaste`; Linux needs an appropriate clipboard provider such as `wl-copy`/`wl-paste` on Wayland or `xclip`/`xsel` on X11, if not already supplied.
- **mpv**, **exiftool**, and **mediainfo** are optional media and metadata helpers for the features that use them.

## Git and GitHub

- **GitHub CLI** (`gh`), **gh-dash**, **LazyGit**, and **diffnav** support the Git and GitHub terminal workflows. GitHub authentication is separate from installing the tools.
- **gh enhance** is an optional GitHub CLI extension.

## Herdr plugins

Install the following nine plugins separately from Herdr; their identifiers, sources, and configuration notes are in the [Herdr plugin inventory](packages/herdr/.config/herdr/plugins.md):

1. Herdr-Nvim
2. herdr-sesh
3. Vim Navigator
4. herdr-pluck
5. Herdr Plus
6. Herdr Customize
7. Herdr Gitview
8. Herdr Plugin Manager
9. herdr-workflows

The **herdr-sesh plugin** is distinct from the standalone `sesh` executable and does not require that executable. HerdrBar is mentioned in a configuration comment only; it is not a declared requirement.

## JavaScript and project tools

- **NVM** manages Node.js versions. Node includes **npm** and **npx**; **Yarn** is needed for the Neovim workflow. **Corepack**, when available for the chosen Node version, can manage project package-manager versions; it may need to be provided separately. Use **prettierd or Prettier** for formatting, noting the filetype-specific requirement above.
- **ESLint**, **Stylelint**, **Nx**, **Jest**, and **Vitest** are project tools: use the versions and dependencies required by each project rather than assuming every project needs all of them.
- **Python 3** is used by Neovim's vtsls patch. **pyenv**, **rbenv**, and **Ruby** are for Python/Ruby workflows as needed. **Bun**, **Deno**, **luacheck**, **markdownlint**, **Copilot CLI**, and **OpenCode** are feature- or project-specific, not prerequisites for every machine. Deno is also used by the Supabase workflow below.

## Neovim-managed tools

Neovim's Mason tool installer is configured to manage these tools; do not install a second copy just to satisfy this configuration:

- `vtsls`
- `angular-language-server`
- `lua-language-server`
- `eslint-lsp`
- `html-lsp`
- `emmet-language-server`
- `stylelint-language-server`
- `css-lsp`
- `some-sass-language-server`
- `graphql-language-service-cli`
- `stylua`
- `marksman`
- `cucumber-language-server`
- `postgres-language-server`

Mason's DAP integration separately manages **`js-debug-adapter`** for JavaScript/TypeScript debugging; it does not need a second installation. Mason's language servers do not replace the project-specific ESLint, Stylelint, or other project dependencies listed above.

## Flutter and Supabase

For Flutter development with this Neovim configuration, install **Flutter** and its **Dart SDK**, as well as **mise**: `flutter-tools.nvim` locates Flutter with `mise where flutter`, so mise must be able to resolve the Flutter installation. Android development additionally needs the **Android SDK** and **OpenJDK 17**; iOS development needs **Xcode on macOS**. Supabase work uses the **Supabase CLI**, **Deno**, and a running **Docker-compatible runtime with Compose** for the local stack. These tools are unnecessary on machines that do not use those workflows.

## Platform-specific software

- **macOS:** **Homebrew** is an optional package manager; **AeroSpace** and **Karabiner-Elements** are needed only for their respective window and keyboard configurations. **Rancher Desktop** is an optional Docker-compatible runtime for local container workflows. **Chrome** is optional for browser and debugging workflows. The existing Brewfile is a separate inventory, not a mandatory installation profile.
- **Omarchy Linux:** the shell configuration refers to these eight external Omarchy plugins; install them only when using the corresponding shell setup:
  - `levi.youtube-music`
  - `mmsbrggr.per-monitor-workspaces`
  - `io.github.juancasanueva.plugin-manager`
  - `jgarza.notification`
  - `akitaonrails.ai-usagebar`
  - `im0001gt.screens`
  - `io.github.smoothpixels.cursor-accent`
  - `io.github.mtolhuys.fathom`

  Other `omarchy.*` entries in the shell layout are built-in components rather than additional external plugins.

## Legacy configurations

**tmux**, **TPM**, **tmuxinator**, standalone **sesh**, and **ranger** are outside the default Herdr workflow. Install them only for an existing or intentional alternative workflow. The tmux and standalone sesh dotfiles in this repository are retained for existing setups but are no longer maintained; this does not describe the status of the upstream tools.
