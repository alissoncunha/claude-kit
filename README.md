# alisson-claude-plugins

Personal marketplace of [Claude Code](https://claude.com/claude-code) plugins — hooks, skills, and workflows I've built for myself and decided to share.

## Install the marketplace

```bash
/plugin marketplace add alissoncunha/claude-plugins
```

Then browse & install:

```bash
/plugin install <plugin-name>@alisson-claude-plugins
```

Or run `/plugin` to pick from the menu.

## Plugins

### [`prompt-improve`](./prompt-improve)

`UserPromptSubmit` hook — Claude begins every response with a `> **Prompt melhorado:** ...` block showing a clarified version of your prompt, then answers based on it. Trivial prompts are passed through unchanged.

Useful for catching ambiguity before it turns into wrong tool calls or wrong code.

```bash
/plugin install prompt-improve@alisson-claude-plugins
```

## Adding a new plugin to this marketplace

1. Create a subdirectory at the repo root: `<plugin-name>/`
2. Inside, add `.claude-plugin/plugin.json` (manifest) and whatever the plugin ships: `hooks/`, `skills/`, `commands/`, `agents/`, `mcp/`…
3. Add an entry to `.claude-plugin/marketplace.json`:
   ```json
   {
     "name": "<plugin-name>",
     "source": "./<plugin-name>",
     "description": "..."
   }
   ```
4. Commit & push — installed users pick it up on their next `/plugin marketplace update`.

## License

MIT — see [LICENSE](LICENSE).
