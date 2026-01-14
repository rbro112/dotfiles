export JAVA_HOME=$(/usr/libexec/java_home -v 17)
export PATH="$JAVA_HOME:$PATH"

export JAVA_HOME_8_aarch64=$(/usr/libexec/java_home -v1.8)
export JAVA_HOME_11_aarch64=$(/usr/libexec/java_home -v11)
export JAVA_HOME_17_aarch64=$(/usr/libexec/java_home -v17)

alias java8='export JAVA_HOME=$JAVA_HOME_8_aarch64'
alias java11='export JAVA_HOME=$JAVA_HOME_11_aarch64'
alias java17='export JAVA_HOME=$JAVA_HOME_17_aarch64'