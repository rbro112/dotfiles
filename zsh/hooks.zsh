# ZSH Hooks
autoload -U add-zsh-hook

# Automatically list directory contents after cd
chpwd_list_contents() {
  l
}
add-zsh-hook chpwd chpwd_list_contents

# Set prompt and window title before each prompt
precmd() {
  title "zsh" "%m" "%55<...<%~"
  set_prompt
}
