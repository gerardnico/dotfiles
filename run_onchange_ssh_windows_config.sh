#!/bin/bash
# This script create a SSH config file on Windows
# So that Herdr can login

# Standard env
SCRIPT_NAME=$(basename "$0")

# This script should not run on Windows if there is no interpreter
# https://www.chezmoi.io/reference/target-types/#scripts-on-windows
# but WSL install bash.exe at C:\Windows\System32\bash.exe
if [ "$CHEZMOI_OS" == "windows" ]; then
  exit
fi

# Wsl config is for WSL Linux
KERNEL=$(uname --kernel-release)
if [[ ! "$KERNEL" =~ "WSL" ]]; then
  echo "$SCRIPT_NAME - Not WSL"
  exit
fi

# Hardcoded
USER_HOME=/mnt/c/Users/ngera

SSH_DIR="$USER_HOME/.ssh"
mkdir -p "$SSH_DIR"

# Path of the identify file from the user home
IDENTITY_FILE_RELATIVE_PATH=".ssh/wsl_id_rsa"

# Copy the private key from path
IDENTITY_FILE_WINDOWS="$USER_HOME/$IDENTITY_FILE_RELATIVE_PATH"
if [ ! -f "$IDENTITY_FILE_WINDOWS" ]; then
  pass ssh-x/wsl_id_rsa > "$IDENTITY_FILE_WINDOWS"
  # The corresponding public key for logging on WSL is in the [authorized_keys](authorized_keys)
fi

# Create the ssh config file
SSH_CONFIG_WINDOWS=$SSH_DIR/config
echo "$SCRIPT_NAME - Creating file $SSH_CONFIG_WINDOWS"
# We use `tee` to be able to use sudo
# We could use `> /dev/null` to not see the output on the terminal
cat << EOF | sudo tee "$SSH_CONFIG_WINDOWS"

# Windows config to login to WSL from windows
Host wsl
    HostName localhost
    Port 22
    User admin
    IdentityFile ~/$IDENTITY_FILE_RELATIVE_PATH
    IdentitiesOnly yes

EOF
