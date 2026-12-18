#!/usr/bin/env bash



###   documentation   ###

# This function is for setting and printing a usage page to the screen.
# It takes a HERE doc or a file as input to set the usage page.
# The print function prints the usage page variable to the screen.



###   source guard   ###

[ -n "${BF__USAGE__LOADED:-}" ] && return 0
BF__USAGE__LOADED=1



###   global variables   ###

declare BF__USAGE__TEXT
BF__USAGE__TEXT=""



###   functions   ###

# Set help page text.
bf__usage_set() {

    # Check if stdin is redirected (non-terminal) and save it to BF__USAGE__TEXT.
    # Strip 1 newline from BF__HELP_USAGE__TEXT.
    # Print an error if input is interactive (keyboard) or empty.
    if [ ! -t 0 ]; then
        IFS= read -r -d '' BF__USAGE__TEXT || true
        BF__USAGE_PAGE__TEXT="${BF__USAGE__TEXT%$'\n'}"
    else
        echo "ERROR: bf__usage: No input. Usage: bf__usage_set << EOF ... EOF, or bf__usage_set < file" >&2; return 1
    fi

}


# Get help page text.
bf__usage_get() {

    # Print help message.
    # Print an error if BF__USAGE__TEXT is not yet set.
    if [ -n "$BF__USAGE__TEXT" ]; then
        echo "$BF__USAGE__TEXT"
    else
        echo "ERROR: bf__usage_get: Help page not yet set. Usage: bf__usage_set << EOF ... EOF, or bf__usage_set < file" >&2; return 1
    fi

}
