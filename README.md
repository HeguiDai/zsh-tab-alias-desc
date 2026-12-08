# zsh-tab-alias-desc

See the command behind each alias when you press Tab in Zsh.
The plugin uses aliases already defined in your shell, including those added by plugins.

With the Oh My Zsh Git plugin enabled, type `gpf` and press **Tab** to see both push aliases.

![Zsh completion showing gpf as git push --force-with-lease --force-if-includes and gpf! as git push --force.](assets/alias-completion.svg)

Selecting an entry inserts the alias name on the command line.

## Installation

Follow the steps for your setup, then start a new shell with `exec zsh`.

### Oh My Zsh

```zsh
git clone https://github.com/Natural-selection1/zsh-tab-alias-desc.git \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-tab-alias-desc"
```

In `~/.zshrc`, append the plugin after your existing `plugins=(...)` line
and before the line that loads Oh My Zsh:

```zsh
plugins+=(zsh-tab-alias-desc)
```

### Plain Zsh

Clone the plugin:

```zsh
git clone https://github.com/Natural-selection1/zsh-tab-alias-desc.git \
  ~/.zsh/plugins/zsh-tab-alias-desc
```

In `~/.zshrc`, load the plugin after `compinit`. If you already initialize
completion, add just the `source` line.

```zsh
autoload -Uz compinit
compinit
source ~/.zsh/plugins/zsh-tab-alias-desc/zsh-tab-alias-desc.plugin.zsh
```

## Compatibility

The minimum supported version is **Zsh 5.9**. The plugin backports
[Zsh's alias descriptions](https://github.com/zsh-users/zsh/commit/9a5f213573fbda6a6d23e985113eaeb849d4ee6d).
Zsh builds that include this change already display descriptions by default.

Descriptions are enabled by default. If your completion settings hide
them, enable them for aliases in command position:

```zsh
zstyle ':completion:*:-command-:*:aliases' verbose yes
```

The bundled completion function is distributed under the [Zsh licence](functions/LICENCE).
