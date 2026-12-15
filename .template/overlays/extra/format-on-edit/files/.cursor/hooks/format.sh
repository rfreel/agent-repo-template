#!/usr/bin/env bash
# Cursor afterFileEdit hook: format quietly, never block the agent.
cat > /dev/null
mise run fmt >/dev/null 2>&1 || true
exit 0
