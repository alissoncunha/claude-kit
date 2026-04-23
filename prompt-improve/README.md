# prompt-improve

Transparent prompt-improve for Claude Code. Every time you submit a prompt, Claude opens the response with:

> **Prompt melhorado:** _(clarified version of your prompt)_

Then answers based on that improved version. Trivial prompts get `_(sem alterações)_` and are passed through.

## Install

Part of the [`alisson-claude-plugins`](../) marketplace:

```bash
/plugin marketplace add alissoncunha/claude-plugins
/plugin install prompt-improve@alisson-claude-plugins
```

## How it works

A `UserPromptSubmit` hook ships JSON with `hookSpecificOutput.additionalContext` on every prompt submission. The injected context instructs Claude to prefix its response with the `> **Prompt melhorado:** ...` block. Zero dependencies, zero network calls — pure bash + the Claude Code hook schema.

See [`hooks/prompt-improve.sh`](hooks/prompt-improve.sh) for the exact instruction.

## Customize

Fork and edit `hooks/prompt-improve.sh`:
- Change the language (default: pt-BR)
- Change the block format
- Change the rules (e.g., always rewrite, never skip trivial prompts)
