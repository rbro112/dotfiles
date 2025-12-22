#!/bin/sh

brew install rbenv
if which rbenv > /dev/null; then eval "$(rbenv init -)"; fi