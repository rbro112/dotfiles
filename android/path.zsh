[[ "$(uname -s)" == "Darwin" ]] || return 0

export ANDROID_HOME=${HOME}/Library/Android/sdk
export TOOLS=${ANDROID_HOME}/tools
export TOOLS_BIN=${TOOLS}/bin/
export PLATFORM_TOOLS=${ANDROID_HOME}/platform-tools
export BUILD_TOOLS=${ANDROID_HOME}/build-tools/31.0.0

# Emulator.wtf
export ANDROID_BIN=~/dotfiles/android/bin/

export PATH="$ANDROID_HOME:$TOOLS:$PLATFORM_TOOLS:$TOOLS_BIN:$BUILD_TOOLS:$XML2AXML:$ANDROID_BIN:$PATH"

# Compiler cache for AOSP
export USE_CCACHE=1