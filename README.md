# nixconf

This is my config for using Nix as a package and dotfiles manager in MacOS. The
package management is done via `nix` itself (with flakes) while the dotfiles are
managed using [`home-manager`](https://github.com/nix-community/home-manager).

## Installation

1. Install nix

   > Disclaimer: this step creates a separate volume in MacOS where `/nix` is
   > mounted and where all the packages and configurations are stored.

   ```bash
   curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
   ```

2. Run `home-manager` and set up
   Make sure that you change the username to match your own (mine is `rajil`).

   ```bash
   nix run github:nix-community/home-manager -- switch --flake .
   ```

You should now be able to run `home-manager` directly from the shell (zsh/fish).

## Customizations

### Adding packages

Packages can be added by appending packages from the [nix package registry](https://search.nixos.org/packages)
to the `packages` list in [`home.nix`](./home.nix).

### Adding dotfiles

Your configuration dotfiles are hardlinked to the nix store whenever you perform
a switch operation. The files in the store are created based on the contents of
the [config](./config) directory recursively due to a configuration defined in
[home.nix](./home.nix). Adding dotfiles is a two-step process:

1. Add whatever you wish to add to your `~/.config` directory inside the
   [./config](./config) directory in this repo.

2. Run `home-manager` to switch config:

```bash
home-manager switch --flake </path/to/this/repo>
```

### Updating Neovim plugins

The deployed `~/.config/nvim` is managed by Home Manager, so `lazy-lock.json`
should not be updated from the normal live Neovim instance. Use the
[`scripts/nvim-repo.bash`](./scripts/nvim-repo.bash) helper instead:

```bash
./scripts/nvim-repo.bash
```

This launches Neovim against the repo checkout while keeping a separate
persistent `NVIM_APPNAME` called `nvim-repo`.

What the script does:

1. Creates a temporary `XDG_CONFIG_HOME`.
2. Symlinks `config/nvim` from this repo into that temporary config root as the
   `nvim-repo` app config.
3. Starts Neovim with `NVIM_APPNAME=nvim-repo`.
4. Reuses your normal `~/.local/share`, `~/.local/state`, and `~/.cache` roots,
   but under the separate `nvim-repo` appname so plugin state does not collide
   with the deployed Home Manager-managed `nvim` instance.

Use this instance to run `:Lazy update`, test changes, and update the tracked
[`config/nvim/lazy-lock.json`](./config/nvim/lazy-lock.json). After testing,
commit the resulting repo changes and then deploy them with Home Manager.
