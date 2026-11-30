#!/usr/bin/env bash

set -euo pipefail

usage () {
    echo "How to configure Maddy's dotfiles"
    echo "================================="
    echo
    echo "usage: ./setup.sh [system name]"
    echo
    echo "This will set up for the given system by:"
    echo "* Linking that system to 'current' in the systems directory."
    echo "* Using 'stow' to symlink everything as required."
    echo

    exit 1
}

stow-it () {
    sudo stow --no-folding -d global root -t /
    sudo stow --no-folding -d systems/current root -t /
    stow --no-folding -d global home -t ~
    stow --no-folding -d systems/current home -t ~
}

main () {
    ln -sfT "$(pwd)/systems/$1" systems/current
    stow-it
}

if [ $# -eq 0 ]; then
    usage
else
    main "$1"
fi
