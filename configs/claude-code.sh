#!/usr/bin/env sh
# Klaket MCP server in Claude Code (user scope = available in every project).
claude mcp add --transport http --scope user klaket https://klaket.io/mcp
# Then open Claude Code, run /mcp, choose "klaket" → Authenticate, sign in on klaket.io and click Authorize.
