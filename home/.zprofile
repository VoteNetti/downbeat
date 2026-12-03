# Managed by downbeat (symlinked from home/.zprofile).
# Machine-specific settings belong in ~/.zprofile.local, which is not tracked.

for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    if [[ -x "$brew_bin" ]]; then
        eval "$("$brew_bin" shellenv)"
        break
    fi
done
unset brew_bin

# nvm's default Node on PATH without loading nvm, which is slow, so editors and other programs
# started from the shell find node and npm. The lazy Oh My Zsh nvm plugin takes over on first use.
nvm_dir="${NVM_DIR:-$HOME/.nvm}"
nvm_version=default
for _ in 1 2 3 4 5; do
    [[ -f "$nvm_dir/alias/$nvm_version" ]] || break
    nvm_version="$(<"$nvm_dir/alias/$nvm_version")"
done
nvm_bins=("$nvm_dir/versions/node/$nvm_version/bin"(N/) "$nvm_dir"/versions/node/v*/bin(N/nOn))
if (( $#nvm_bins )) && (( ! ${path[(Ie)$nvm_bins[1]]} )); then
    path=("$nvm_bins[1]" $path)
fi
unset nvm_dir nvm_version nvm_bins

[[ -f "$HOME/.zprofile.local" ]] && source "$HOME/.zprofile.local"
