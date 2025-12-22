#!/bin/sh

echo "> Installing Java 11"
brew install java11
sudo ln -sfn /opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk-11.jdk

echo "> Installing Java 8"
brew install --cask adoptopenjdk8

echo "> Installing Java 17"
brew install openjdk@17