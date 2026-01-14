#!/bin/bash

# Global variable to store the last directory checked
LAST_AWS_DIR=""

# Function to export AWS profile based on current directory
set_aws_profile() {
    current_dir=$(pwd)
    
    # Only update if we've changed directories
    if [ "$current_dir" != "$LAST_AWS_DIR" ]; then
        LAST_AWS_DIR="$current_dir"
        
        # Add your directory mappings here
        # Customize these paths for your setup
        case "$current_dir" in
            $HOME/Documents/work*)
                if [ "$AWS_PROFILE" != "$AWS_PROFILE_EMERGE" ]; then
                    aws_emerge
                    echo "AWS Profile set to: $AWS_PROFILE_EMERGE"
                fi
                ;;
            $HOME/Documents/personal*)
                if [ "$AWS_PROFILE" != "$AWS_PROFILE_PERSONAL" ]; then
                    aws_personal
                    echo "AWS Profile set to: $AWS_PROFILE_PERSONAL"
                fi
                ;;
            *)
                # Optional: Set a default profile or clear the profile
                # unset AWS_PROFILE AWS_DEFAULT_PROFILE
                ;;
        esac
    fi
}

# Function to show current AWS profile
show_aws_profile() {
    echo "Current AWS Profile: $AWS_PROFILE"
    aws configure list
}

# For Bash, add this to your .bashrc:
if [ -n "$BASH_VERSION" ]; then
    # Append to PROMPT_COMMAND if it exists, otherwise create it
    if [ -z "$PROMPT_COMMAND" ]; then
        PROMPT_COMMAND="set_aws_profile"
    else
        PROMPT_COMMAND="set_aws_profile;$PROMPT_COMMAND"
    fi
fi

# For Zsh, add this to your .zshrc:
if [ -n "$ZSH_VERSION" ]; then
    precmd() { set_aws_profile; }
fi

# Optional: Add this to your .aws-profile.sh if you want to disable the automatic checking temporarily
disable_auto_aws_profile() {
    if [ -n "$BASH_VERSION" ]; then
        PROMPT_COMMAND=${PROMPT_COMMAND//set_aws_profile;/}
    elif [ -n "$ZSH_VERSION" ]; then
        unfunction precmd
    fi
    echo "Automatic AWS profile switching disabled"
}

enable_auto_aws_profile() {
    if [ -n "$BASH_VERSION" ]; then
        PROMPT_COMMAND="set_aws_profile;$PROMPT_COMMAND"
    elif [ -n "$ZSH_VERSION" ]; then
        # shellcheck disable=SC2317
        precmd() { set_aws_profile; }
    fi
    echo "Automatic AWS profile switching enabled"
}