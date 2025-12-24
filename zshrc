# ----------------------------
# Homebrew
# ----------------------------
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
export PATH="/home/linuxbrew/.linuxbrew/bin:$PATH"
setopt global_export
# ----------------------------
# FSL & FreeSurfer
# ----------------------------
export FSLEYES_SITE_CONFIG_DIR=/home-local/rudravg/softwares/fsl/my_settings
export PATH=/usr/local/bin:$PATH
export PATH=/usr/local/go/bin:$PATH

# ----------------------------
# Singularity
# ----------------------------
#export PATH=/home/local/VANDERBILT/rudravg/apps/singularity/singularity-ce-4.2.1/bin:$PATH
#export PATH=/home/local/VANDERBILT/caily/Apps/singularity/singularity-ce-3.8.0/bin:$PATH
export PATH=/home/local/VANDERBILT/rudravg/apps/singularity_main/bin:$PATH
# ----------------------------
# Aliases
# ----------------------------
alias nicat="uvx niicat"
alias landman01='ssh rudravg@landman01.accre.vanderbilt.edu'
alias rambam='ssh rudravg@MASI-RAMBAM.vuds.vanderbilt.edu'
alias hickory='ssh rudravg@hickory.accre.vanderbilt.edu'
alias cpwd='pwd | xclip -selection clipboard'
alias mibrain='bash /home-local/rudravg/softwares/MI-Brain-2020.04.09_r2e0ff5-linux-x86_64/MI-Brain.sh'
alias ls="eza --icons=always"
export LS_COLORS="*.nii=38;5;208;01:*.nii.gz=38;5;208;01:${LS_COLORS}"
alias vim="nvim"
alias make_nifti="dcm2niix -z y -f %p_%s"

# ----------------------------
# History
# ----------------------------
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# ----------------------------
# Conda
# ----------------------------
__conda_setup="$('/home/local/VANDERBILT/rudravg/new_miniconda/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/local/VANDERBILT/rudravg/new_miniconda/etc/profile.d/conda.sh" ]; then
        . "/home/local/VANDERBILT/rudravg/new_miniconda/etc/profile.d/conda.sh"
    else
        export PATH="/home/local/VANDERBILT/rudravg/new_miniconda/bin:$PATH"
    fi
fi
unset __conda_setup

# ----------------------------
# CUDA (different host handling)
# ----------------------------
if [[ $(hostname) == masi-47.vuds.vanderbilt.edu ]]; then
    export FSLEYES_SITE_CONFIG_DIR=/home-local/rudravg/softwares/fsl/my_settings
    #export FREESURFER_HOME=/home-local/rudravg/softwares/freesurfer
    #source $FREESURFER_HOME/SetUpFreeSurfer.sh
    export PATH=/usr/local/bin:$PATH
elif [[ $(hostname) == MASI-57.vuds.vanderbilt.edu ]]; then
    echo "Chloe's Machine..."
    export CUDADIR="/usr/local/cuda-12.2/"
    export CUDA_PATH="/usr/local/cuda-12.2"
    export PATH="/usr/local/cuda-12.2/bin:$PATH"
    export CMAKE_CUDA_COMPILER="/usr/local/cuda-12.2/bin/nvcc"
    export LD_LIBRARY_PATH="/usr/local/cuda-12.2/lib64:$LD_LIBRARY_PATH"
elif [[ $(hostname) == MASI-49.vuds.vanderbilt.edu ]]; then
    echo "Chenyu's Machine..."
    export CUDADIR="/usr/local/cuda-11.8/"
    export CUDA_PATH="/usr/local/cuda-11.8"
    export PATH="/usr/local/cuda-11.8/bin:$PATH"
    export CMAKE_CUDA_COMPILER="/usr/local/cuda-11.8/bin/nvcc"
    export LD_LIBRARY_PATH="/usr/local/cuda-11.8/lib64:$LD_LIBRARY_PATH"
elif [[ $(hostname) == masi-50.vuds.vanderbilt.edu ]]; then
    echo "PK's Machine..."
    export CUDADIR="/usr/local/cuda-12.4/"
    export CUDA_PATH="/usr/local/cuda-12.4"
    export PATH="/usr/local/cuda-12.4/bin:$PATH"
    export CMAKE_CUDA_COMPILER="/usr/local/cuda-12.4/bin/nvcc"
    export LD_LIBRARY_PATH="/usr/local/cuda-12.4/lib64:$LD_LIBRARY_PATH"
elif [[ $(hostname) == goat.vuds.vanderbilt.edu ]]; then
    echo "Goat..."
    export PATH="/home-local/kimm58/apps/R-4.4.1/bin:$PATH"
    export R_HOME="/home-local/kimm58/apps/R-4.4.1"
    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/home-local/kimm58/apps/R-4.4.1/lib"
else
    echo "Gaurav's Machine..."
    export CUDADIR="/usr/local/cuda-12.0/"
    export CUDA_PATH="/usr/local/cuda-12.0"
    export PATH="/usr/local/cuda-12.0/bin:$PATH"
    export CMAKE_CUDA_COMPILER="/usr/local/cuda-12.0/bin/nvcc"
    export LD_LIBRARY_PATH="/usr/local/cuda-12.0/lib64:$LD_LIBRARY_PATH"
fi

# ----------------------------
# Other paths
# ----------------------------
export ANTSPATH=/nfs/masi/caily/apps/ants/bin
export PATH=$ANTSPATH:$PATH
export PATH="/home-local/rudravg/softwares/impressive:$PATH"
export PATH="/home-local/rudravg/softwares/QuPath/bin:$PATH"
export PATH="/home-local/rudravg/softwares/mrtrix3/bin:$PATH"
export PATH="/nfs/masi/caily/apps/convert3d/c3d-1.0.0-Linux-x86_64/bin:$PATH"
export PATH="/home-local/VANDERBILT/rudravg/.cargo/bin:$PATH"
export PATH="/home-nfs2/local/VANDERBILT/rudravg/network_softwares:$PATH"
export PATH=$PATH:/home/local/VANDERBILT/rudravg/abin


export GOPATH=${HOME}/go
export PATH=/usr/local/go/bin:${PATH}:${GOPATH}/bin

# ----------------------------
# Misc
# ----------------------------
export XNAT_HOST=https://xnat.vanderbilt.edu/xnat
export R_LIBS=$HOME/R
export EDITOR="nvim"
export VISUAL="nvim"
export UV_TOOL_DIR="/home-local/rudravg/tools"

# ----------------------------
# Plugins
# ----------------------------
source /home/linuxbrew/.linuxbrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /home/linuxbrew/.linuxbrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
. "$HOME/.local/bin/env"
eval "$(uv generate-shell-completion zsh)"
eval "$(uvx --generate-shell-completion zsh)"

# ----------------------------
# NVM
# ----------------------------

export NVM_DIR="$HOME/.nvm"
#export YAZI_CONFIG_HOME="$HOME/.config/yazi"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Zoxide
# ----------------------------
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
    alias cd="z"
fi

# ----------------------------
# Starship
# ----------------------------
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
if command -v starship &> /dev/null; then
    eval "$(starship init zsh)"
fi

export EZA_CONFIG_DIR="/home/local/VANDERBILT/rudravg/.config/eza/themes"
umask 0007
export YAZI_CONFIG_HOME="$HOME/.config/yazi-alt"

alias trte='f(){ dcmdump +P "0018,0080" +P "0018,0081" "$1" | awk -F"[][]" '\''/0080/{tr=$2}/0081/{te=$2}END{print "TR="tr"  TE="te}'\''; }; f'

export PATH=/home-local/software/nii2mesh/src:/home/local/VANDERBILT/rudravg/.nvm/versions/node/v18.20.8/bin:/usr/local/go/bin:/home-nfs2/local/VANDERBILT/rudravg/network_softwares:/home-local/VANDERBILT/rudravg/.cargo/bin:/nfs/masi/caily/apps/convert3d/c3d-1.0.0-Linux-x86_64/bin:/home-local/rudravg/softwares/mrtrix3/bin:/home-local/rudravg/softwares/QuPath/bin:/home-local/rudravg/softwares/impressive:/nfs/masi/caily/apps/ants/bin:/usr/local/bin:/home-local/rudravg/softwares/freesurfer/bin:/home-local/rudravg/softwares/freesurfer/fsfast/bin:/home-local/rudravg/softwares/freesurfer/tktools:/home-local/rudravg/softwares/fsl/share/fsl/bin:/home-local/rudravg/softwares/fsl/share/fsl/bin:/home-local/rudravg/softwares/freesurfer/mni/bin:/home/local/VANDERBILT/rudravg/new_miniconda/condabin:/home/local/VANDERBILT/rudravg/apps/singularity_main/bin:/usr/local/go/bin:/usr/local/bin:/home-local/rudravg/softwares/freesurfer/bin:/home-local/rudravg/softwares/freesurfer/fsfast/bin:/home-local/rudravg/softwares/freesurfer/tktools:/home-local/rudravg/softwares/fsl/share/fsl/bin:/home-local/rudravg/softwares/fsl/share/fsl/bin:/home-local/rudravg/softwares/freesurfer/mni/bin:/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:/home/local/VANDERBILT/rudravg/.cargo/bin:/home-local/rudravg/softwares/fsl/share/fsl/bin:/home-local/rudravg/softwares/fsl/share/fsl/bin:/home/local/VANDERBILT/rudravg/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/local/VANDERBILT/rudravg/abin:/home/local/VANDERBILT/rudravg/go/bin

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

export PATH="$PATH:$HOME/.local/bin"

echo $(hostname)
##sshfs is dump, don't use
#if [ "$(hostname)" != "masi-47.vuds.vanderbilt.edu" ]; then
#    mkdir -p "/home/linuxbrew"
#   # mkdir -p "/home-local/rudravg/softwares"
   # sshfs rudravg@masi-47.vuds.vanderbilt.edu:/home-local/rudravg/softwares /home-local/rudravg/softwares -o reconnect     
#    sshfs rudravg@masi-47.vuds.vanderbilt.edu:/home/linuxbrew /home/linuxbrew -o reconnect
#    echo "[Mounted Homebrew]"
#fi 
export FREESURFER_HOME=/usr/local/freesurfer/8.1.0
source $FREESURFER_HOME/SetUpFreeSurfer.sh
export LD_LIBRARY_PATH=/usr/local/freesurfer/8.1.0/MCRv97/runtime/maci64:/usr/local/freesurfer/8.1.0/MCRv97/bin/maci64:/usr/local/freesurfer/8.1.0/MCRv97/sys/os/maci64:/usr/local/freesurfer/8.1.0/MCRv97/extern/bin/maci64

ct_part() {
    dcmdump "$1" \
      | awk -F"[][]" '/0018,0015/ {print $2}'
}

