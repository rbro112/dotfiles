# Ryan's dotfiles

Just making this since I'm sick of syncing my profiles everytime I switch computers.

![Screenshot of prompt](https://i.imgur.com/cXkMWl4)

Heavily inspired by https://github.com/mathiasbynens/dotfiles. Modified to work with zsh.

## Setup

```bash
git clone https://github.com/rbro112/dotfiles.git ~/dotfiles
cd ~/dotfiles
./scripts/setup
```

The interactive setup creates machine-local Git configuration, links the shell
and Ghostty configuration, installs the Brewfile, selects the pinned runtimes,
and installs the pinned `gh-stack` extension.

Before opening a new shell, add secrets to the ignored local configuration:

```bash
$EDITOR .localrc
```

Use `./install.sh` for automated environments. It delegates to the same setup in
non-interactive mode.

## Updating

```bash
cd ~/dotfiles
git pull
./scripts/setup
```

## Local configuration

- `.localrc` stores API keys and other machine-specific environment variables.
- `git/gitconfig.local.symlink` stores Git identity and credential settings.
- Both files are ignored by Git; their tracked `.example` files document the
  expected shape without containing secrets.

## Pinned tools

- Node is pinned by `.nvmrc` and installed through NVM.
- Python and Ruby are explicitly pinned to their system selections through
  `.python-version` and `.ruby-version`.
- Java 8, 11, and 17 are installed by the Brewfile, with Java 17 as the shell
  default.
- `gh-stack` is pinned in `scripts/setup`.
