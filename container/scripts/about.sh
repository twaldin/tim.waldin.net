#!/bin/bash
source "$(dirname "$0")/shared-functions.sh"
emit_url "about"

echo ""
create_box "About Me" "Hi, I'm Tim. I build evals for AI agents at lindy.ai in San Francisco:
scoring live runs, replaying failures, optimizing prompts.

On my own I benchmarked 155 model + coding tool pairs on up to 42 real bugs,
and I make easl, a desktop app for running coding agents.

type projects to see what I've shipped
type contact to get in touch" "$PURPLE" 80
echo ""
