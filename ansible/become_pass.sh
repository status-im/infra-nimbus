#!/usr/bin/env bash
# Used via BECOME_PASSWORD_FILE to avoid re-evaluation on every task.
case "$(type -t ift_become_pass)" in
    function|file)
        ift_become_pass "$@"
        ;;
    *)
        echo "Error: ift_become_pass is not available in the current context." >&2
        exit 1
        ;;
esac
