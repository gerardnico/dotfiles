
# Eval create the try function that is
# a wrapper around the rugby file
if  declare -F try >/dev/null; then
  # Why? if the try function exists
  # `try init "$HOME/src/tries"` tries to create a new directory
  return
fi
# TRY_PATH (ie ~/src/tries)
eval "$(try init "$HOME/src/tries")"
