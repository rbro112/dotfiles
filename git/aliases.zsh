function __git_prompt_git() {
  GIT_OPTIONAL_LOCKS=0 command git "$@"
}

# Outputs the name of the current branch
# Usage example: git pull origin $(git_current_branch)
# Using '--quiet' with 'symbolic-ref' will not cause a fatal error (128) if
# it's not a symbolic ref, but in a Git repo.
function git_current_branch() {
  local ref
  ref=$(__git_prompt_git symbolic-ref --quiet HEAD 2> /dev/null)
  local ret=$?
  if [[ $ret != 0 ]]; then
    [[ $ret == 128 ]] && return  # no git repo.
    ref=$(__git_prompt_git rev-parse --short HEAD 2> /dev/null) || return
  fi
  echo ${ref#refs/heads/}
}

# Check if main exists and use instead of master
function git_main_branch() {
  command git rev-parse --git-dir &>/dev/null || return
  local branch
  for branch in main trunk; do
    if command git show-ref -q --verify refs/heads/$branch; then
      echo $branch
      return
    fi
  done
  echo master
}

# Rename a branch locally and on remote
function grename() {
  if [[ -z "$1" || -z "$2" ]]; then
    echo "Usage: $0 old_branch new_branch"
    return 1
  fi

  # Rename branch locally
  git branch -m "$1" "$2"
  # Rename branch in origin remote
  if git push origin :"$1"; then
    git push --set-upstream origin "$2"
  fi
}

# New Branch
gnb() {
    git fetch && git checkout -b rb-$1 origin/$(git_main_branch);
}

# Aliases in Alphatbetical order. 
# Taken from Oh-my-zsh https://github.com/ohmyzsh/ohmyzsh/blob/master/plugins/git/git.plugin.zsh

alias g='git'

alias ga='git add'

alias gb='git branch'
alias gbD='git branch -D'

alias gcmsg='git commit -m'

alias gco='git checkout'
alias gcob='git checkout -b'
alias gcom='git checkout $(git_main_branch)'

alias gpl='git pull'
alias gplum='git pull upstream $(git_main_branch)'

alias gp='git push'
alias gpu='git push -u'
alias gpoH='git push origin HEAD'

alias grb='git rebase'
alias grbm='git rebase $(git_main_branch)'

# Sync current branch with trunk (similar to gt sync)
# Fetches latest, updates trunk, rebases current branch, and cleans up merged branches
gsync() {
    local main_branch=$(git_main_branch)
    local current_branch=$(git_current_branch)

    # Fetch with prune so stale remote tracking branches are removed
    git fetch --prune origin || return 1

    if [[ "$current_branch" == "$main_branch" ]]; then
        # On trunk, just pull to update
        git pull origin "$main_branch"
    else
        # Update local trunk without switching to it
        git branch -f "$main_branch" "origin/$main_branch"

        # If current branch's remote is gone, switch to trunk
        if ! git rev-parse --verify "origin/$current_branch" &>/dev/null; then
            echo "Branch '$current_branch' has been merged. Switching to $main_branch."
            git checkout "$main_branch"
        else
            git rebase "$main_branch"
        fi
    fi

    # Delete any local branches whose remote tracking branch is gone
    local gone_branches=$(git branch -vv | grep ': gone]' | sed 's/^[* +]*//' | awk '{print $1}')
    if [[ -n "$gone_branches" ]]; then
        echo "$gone_branches" | while read -r branch; do
            echo "Deleting merged branch: $branch"
            git branch -D "$branch"
        done
    fi
}

# `gs` is now `gh stack` (see gh-stack.zsh); `git status` moved to `gst`.
alias gst='git status'