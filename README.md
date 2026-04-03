# ls-git-indicator

A zsh plugin that adds an aligned, color-coded `[git]` indicator to `ls -l` output for directories that are git repositories.

## Features

- Overrides `ls` to detect git repos when using long format (`-l`)
- Adds an orange `[git]` marker, vertically aligned
- Preserves original `ls` colors and formatting
- No-op for non-long-format `ls` calls

## Installation

### Oh My Zsh

Clone into your custom plugins directory:

```sh
git clone https://github.com/YOUR_USER/ls-git-indicator ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/ls-git-indicator
```

Then add it to your plugins list in `~/.zshrc`:

```sh
plugins=(... ls-git-indicator)
```

### Zinit

```sh
zinit light YOUR_USER/ls-git-indicator
```

### Antigen

```sh
antigen bundle YOUR_USER/ls-git-indicator
```

### Manual

Source the plugin file in your `.zshrc`:

```sh
source /path/to/ls-git-indicator/ls-git-indicator.plugin.zsh
```

## Example

```
drwxr-xr-x  14 user  staff  448 Apr  2 19:45 my-project          [git]
drwxr-xr-x   8 user  staff  256 Mar 20 20:25 some-folder
drwxr-xr-x  13 user  staff  416 Apr  2 13:51 another-repo        [git]
```

## License

MIT
