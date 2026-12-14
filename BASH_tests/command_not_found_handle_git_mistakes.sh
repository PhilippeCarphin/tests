#!/usr/bin/env bash

_cmdnf_git(){
    case $1 in
        gitremote) shift  ; exec echo A git remote "$@" ;;
        gitremote*) sscommand=${1#gitremote}shift ; exec echo B git remote ${1#gitremote} ;;
    esac

    if (( $# < 2 )) ; then
        return
    fi

    case $1 in
        g) subcommand=${2#it} ;;
        gi) subcommand=${2#t} ;;
        git*) subcommand=${1#git}${2} ;;
        gitremote) subcommand=remote ;;
        *) return ;;
    esac
    shift 2

    printf -- "--> git $subcommand ...\n" >&2
    exec git "$subcommand" "$@"
}
command_not_found_handle(){
    _cmdnf_git "$@"

    printf "$1: command not found\n" >&2
    return 127
}
