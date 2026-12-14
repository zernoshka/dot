# For non-login shells, source ~/.profile if it exists and hasn't been sourced already
# Allows bash scripts to source environment vars from ~/.profile
HISTFILE=/dev/null
if [[ $- == *i* ]]; then
  [[ -f "$HOME/.profile" ]] && source "$HOME/.profile"
fi
