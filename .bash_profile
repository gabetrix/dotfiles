#!/bin/bash
# shellcheck source-path=SCRIPTDIR

# Only run on macOS
if [[ "$OSTYPE" == "darwin"* ]]; then
  # needed for brew
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
# Claude Code CLI (and other user-installed tools)
export PATH="$HOME/.local/bin:$PATH"
if [ -r ~/.bashrc ]; then
  # shellcheck source=.bashrc
  source ~/.bashrc
fi
export BASH_SILENCE_DEPRECATION_WARNING=1

[[ -r "/usr/local/etc/profile.d/bash_completion.sh" ]] && . "/usr/local/etc/profile.d/bash_completion.sh" 
 
. "$HOME/.cargo/env"
