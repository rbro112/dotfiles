# gh stack (github/gh-stack) — stacked PRs
#
# `gh stack alias` normally installs a one-line forwarder into ~/.local/bin/gs
# that just runs `exec gh stack "$@"`. We define the equivalent here (plus
# graphite-style short subcommands) so it lives in the dotfiles and applies to
# every shell session, rather than a machine-local file regenerated per machine.
#
# `gs` is gh-stack's default alias name. `gs` on its own, or with any real
# gh-stack subcommand, forwards straight to `gh stack`. The short forms below
# mirror Graphite's `gt` shortcuts for the commands used most often:
#
#   gs                -> overview / help
#   gs i   | init     -> gh stack init      initialize a stack
#   gs c   | create   -> gh stack add       add a branch on top   (~ gt create)
#   gs s   | submit   -> gh stack submit    create/update PRs     (~ gt submit)
#   gs sy  | sync     -> gh stack sync      sync local w/ remote  (~ gt sync)
#   gs co  | checkout -> gh stack checkout  checkout a stack      (~ gt checkout)
#   gs sw  | switch   -> gh stack switch    interactively switch
#   gs u   | up       -> gh stack up        move up the stack     (~ gt up)
#   gs d   | down     -> gh stack down      move down the stack   (~ gt down)
#   gs t   | top      -> gh stack top       jump to top of stack
#   gs b   | bottom   -> gh stack bottom    jump to bottom of stack
#   gs tr  | trunk    -> gh stack trunk     checkout the trunk
#   gs l   | ls | log -> gh stack view      view the current stack (~ gt log)
#   gs r   | restack  -> gh stack rebase    rebase the stack      (~ gt restack)
#   gs m   | modify   -> gh stack modify    interactively restructure
#
# Anything else (add, push, link, unstack, feedback, ...) passes through
# unchanged, so the full native subcommand names all still work.

# zsh expands aliases at parse time, so if `gs` is still an alias in an
# already-running shell (e.g. before this file was added), sourcing this file
# via `reload` would parse `gs()` as the alias and fail with "defining function
# based on alias". Drop any stale alias first so `reload` always redefines it.
unalias gs 2>/dev/null
gs() {
  local sub="$1"
  if (( $# > 0 )); then shift; fi

  case "$sub" in
    ""             ) gh stack ;;
    i  | init      ) gh stack init "$@" ;;
    c  | create    ) gh stack add "$@" ;;
    s  | submit    ) gh stack submit "$@" ;;
    sy | sync      ) gh stack sync "$@" ;;
    co | checkout  ) gh stack checkout "$@" ;;
    sw | switch    ) gh stack switch "$@" ;;
    u  | up        ) gh stack up "$@" ;;
    d  | down      ) gh stack down "$@" ;;
    t  | top       ) gh stack top "$@" ;;
    b  | bottom    ) gh stack bottom "$@" ;;
    tr | trunk     ) gh stack trunk "$@" ;;
    l  | ls | log  ) gh stack view "$@" ;;
    r  | restack   ) gh stack rebase "$@" ;;
    m  | modify    ) gh stack modify "$@" ;;
    *              ) gh stack "$sub" "$@" ;;
  esac
}
