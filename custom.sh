# Terminal prompt
export PS1='[\u@\h \W]$ '

# Conda initialization
if [ -f "$HOME/anaconda3/etc/profile.d/conda.sh" ]; then
    . "$HOME/anaconda3/etc/profile.d/conda.sh"
elif [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
    . "$HOME/miniconda3/etc/profile.d/conda.sh"
fi

# Conda aliases
alias small='conda activate small'
alias devito='conda activate devito'
alias trans='conda activate transcranial'
alias nsd='conda activate nsd'
alias conda_de='conda deactivate'

# General commands
alias give='chmod +x'
alias reload='source ~/.bashrc'
alias backup='mkdir -p "$HOME/bashrc_backup"; cp "$HOME/.bashrc.d/custom.sh" "$HOME/bashrc_backup/custom.sh_$(date +%Y%m%d_%H%M%S)"'

# GPU monitoring
alias see='watch -n 1 nvidia-smi'
alias nv='nvidia-smi'

# WashU servers
alias s3='ssh wg-bzhou@10.27.134.2'
alias wa8='ssh wg-bzhou@10.27.134.3'
alias c03='ssh wg-bzhou@10.27.134.4'

# Shared storage
shared() {
    if [ "$(hostname -s)" = "anastasio-s3" ]; then
        cd /srv/local/shared/
    else
        cd /shared-data/anastasio-s3/
    fi
}

alias data='cd /srv/data/'

# tmux
alias tmux_make='tmux new -s work'
alias tmux_kill='tmux kill-server'
alias tmux_a='tmux attach -t'

# GPU ordering
export CUDA_DEVICE_ORDER=PCI_BUS_ID
