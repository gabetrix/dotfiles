#!/usr/bin/env bash
#
# Back up dotfiles from the local home directory into this repository.
# Usage: ./backup.sh
set -euo pipefail

# Always operate relative to the repository, regardless of where it's run from
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FILES=(
	.alacritty.toml
	.bash_profile
	.bashrc
	.git-prompt.sh
	.tmux.conf
	.vimrc
)

updated=0
for file in "${FILES[@]}"; do
	src="$HOME/$file"
	dest="$DOTFILES_DIR/$file"

	if [[ ! -f "$src" ]]; then
		echo "skip     $file (not found in $HOME)"
		continue
	fi

	if [[ -f "$dest" ]] && cmp -s "$src" "$dest"; then
		echo "same     $file"
	else
		cp "$src" "$dest"
		echo "updated  $file"
		updated=$((updated + 1))
	fi
done

echo "Done: $updated file(s) updated in $DOTFILES_DIR"
