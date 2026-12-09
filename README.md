# zsh-tab-alias-desc

See the command behind each alias when you press Tab in Zsh.
The plugin uses aliases already defined in your shell, including those added by plugins.

![example](assets/alias-completion.svg)

To expand an alias on the command line,
press `Ctrl-X` followed by `a`, the default Zsh key binding.

## Installation

### Oh My Zsh

```zsh
git clone https://github.com/Natural-selection1/zsh-tab-alias-desc.git \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-tab-alias-desc"
```

In `~/.zshrc`, append the plugin to your existing `plugins=(...)`:

```zsh
plugins+=(... zsh-tab-alias-desc)
```

### Plain Zsh

Clone the plugin:

```zsh
git clone https://github.com/Natural-selection1/zsh-tab-alias-desc.git \
  ~/.zsh/plugins/zsh-tab-alias-desc
```

In `~/.zshrc`, load the plugin after `compinit`.
If you already initialize completion, add just the `source` line.

```zsh
autoload -Uz compinit
compinit
source ~/.zsh/plugins/zsh-tab-alias-desc/zsh-tab-alias-desc.plugin.zsh
```

## Compatibility

The minimum supported version is **Zsh 5.9**.
The plugin backports [Zsh's alias descriptions](https://github.com/zsh-users/zsh/commit/9a5f213573fbda6a6d23e985113eaeb849d4ee6d).

On Zsh 5.10 and later, the plugin uses Zsh's built-in completion.
The first interactive shell shows a one-time reminder that
you can remove the plugin from your configuration.
