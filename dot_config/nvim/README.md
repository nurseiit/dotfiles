# nurs.nvim

### About

Heavily based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) with my own customisations that were accumulated by using a bunch of other distributions at work - mainly doing web dev with React / TypeScript and occasionally Rust.

### Installation

Requirements:

- Make sure to review the readmes of the plugins if you are experiencing errors. In particular:
  - [ripgrep](https://github.com/BurntSushi/ripgrep#installation) is required for multiple [telescope](https://github.com/nvim-telescope/telescope.nvim#suggested-dependencies) pickers.
  - [fd-find](https://github.com/sharkdp/fd#installation) is also required

- Run `:checkhealth` to diagnose any issues with your installation or any neovim compatibility issues

- You may need a clipboard provider depending on your distro: I use `xsel` on Ubuntu

Neovim's configurations are located under the following paths, depending on your OS:

| OS    | PATH                                      |
| :---- | :---------------------------------------- |
| Linux | `$XDG_CONFIG_HOME/nvim`, `~/.config/nvim` |
| MacOS | `$XDG_CONFIG_HOME/nvim`, `~/.config/nvim` |

Clone this repo:

```sh
git clone https://github.com/nurseiit/nurs.nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```

### Post Installation

Start Neovim

```sh
nvim
```

The `Lazy` plugin manager will start automatically on the first run and install the configured plugins - as can be seen in the introduction video. After the installation is complete you can press `q` to close the `Lazy` UI and **you are ready to go**! Next time you run nvim `Lazy` will no longer show up.

If you would prefer to hide this step and run the plugin sync from the command line, you can use:

```sh
nvim --headless "+Lazy! sync" +qa
```

### TypeScript standalone files

`typescript-tools` needs a `tsserver` executable. Install TypeScript with `bun add -g typescript` or `npm install -g typescript`, or use `:MasonInstall typescript-language-server`.

Standalone `.ts`/`.tsx` files without a `tsconfig.json` get their types from Neovim's data directory:

```sh
npm install --prefix "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/types" @types/node @types/react @types/react-dom
```

Or with Bun:

```sh
mkdir -p "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/types"
cd "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/types" && bun add @types/node @types/react @types/react-dom
```

If that directory is empty, the config looks for `@types` in the `node_modules` that provides `tsserver`, under `$MASON/packages/typescript-language-server/node_modules`, then in `~/.bun/install/global/node_modules`.
