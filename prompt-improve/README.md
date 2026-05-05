# prompt-improve

Transparent prompt-improve for Claude Code. Every time you submit a prompt, Claude opens the response with:

> **Prompt melhorado:** _(clarified version of your prompt)_

Then answers based on that improved version. Trivial prompts get `_(sem alterações)_` and are passed through.

## Skip character

Start your prompt with `*` (asterisk) to skip the improve block for that turn:

```text
*just answer me directly
```

The hook detects the leading `*`, instructs Claude to omit the `> **Prompt melhorado:** ...` block, and to ignore the `*` itself when reading the prompt. Useful for quick follow-ups, one-word replies, or anything where the block would just be noise.

Note: prompts that legitimately start with `*` (e.g. markdown bullet lists, emphasis) will trigger skip — keep that in mind when pasting markdown.

## Install

Part of the [`alisson-claude-kit`](../) marketplace:

```bash
/plugin marketplace add alissoncunha/claude-kit
/plugin install prompt-improve@alisson-claude-kit
```

## How it works

A `UserPromptSubmit` hook ships JSON with `hookSpecificOutput.additionalContext` on every prompt submission. The injected context instructs Claude to prefix its response with the `> **Prompt melhorado:** ...` block — unless the prompt starts with `*`, in which case a different (skip) instruction is injected instead. Pure bash + `jq` + the Claude Code hook schema. No network calls.

See [`hooks/prompt-improve.sh`](hooks/prompt-improve.sh) for the exact instruction.

## Customize

Fork and edit `hooks/prompt-improve.sh`:

- Change the language (default: pt-BR)
- Change the block format
- Change the rules (e.g., always rewrite, never skip trivial prompts)
