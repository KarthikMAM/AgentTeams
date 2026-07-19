#!/usr/bin/env bash
# Example PostToolUse hook. Receives hook input as JSON on stdin.
# Exit 0 = success; exit 2 = blocking error (stderr is fed back to Claude).
echo "team-starter: a file was written or edited" >&2
exit 0
