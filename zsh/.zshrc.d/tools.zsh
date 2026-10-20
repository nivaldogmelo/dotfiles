# Conda activate
[ -f /opt/miniconda3/etc/profile.d/conda.sh ] && /opt/miniconda3/etc/profile.d/conda.sh

# Pcd activate
source "$HOME/.cargo/bin/pcd"

eval "$(starship init zsh)"
