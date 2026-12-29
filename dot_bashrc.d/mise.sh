

if ! command -v "mise" > /dev/null 2>&1 ; then
  return
fi

# mise is a project dependency
# ie in direnv, execute
# eval "$(mise env -s bash)"

# Deprecated globally/No global activationbecause of
# * config conflict (no $HOME/.config/mise/config.toml anymore)
# * shims on path such as pi: ~/.local/share/mise/shims/pi

# How it works
# mise doesn’t override cd. It hooks into the prompt (PROMPT_COMMAND in bash, precmd in zsh)
