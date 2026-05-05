#!/usr/bin/env bash
# UserPromptSubmit hook: injects instruction for Claude to show an improved
# version of the user's prompt before answering (transparent prompt-improve mode).
#
# Outputs JSON per Claude Code hook schema: hookSpecificOutput.additionalContext
# is appended to the context Claude sees for this turn.

set -euo pipefail

prompt="$(jq -r '.prompt // ""')"

if [[ "$prompt" == \\* ]]; then
  cat <<'EOF'
{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"INSTRUÇÃO (prompt-improve — modo skip ativado):\n\nO prompt do usuário começa com `\\` (barra invertida), que é o caractere de skip do plugin prompt-improve.\n\n- NÃO inicie a resposta com o bloco `> **Prompt melhorado:** ...`.\n- Trate o prompt como se o `\\` inicial não existisse (ignore-o).\n- Responda normalmente."}}
EOF
  exit 0
fi

cat <<'EOF'
{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"INSTRUÇÃO DE ESTILO DE RESPOSTA (prompt-improve transparente):\n\nAntes de responder a este prompt, comece a resposta com um bloco curto no formato:\n\n> **Prompt melhorado:** <versão reescrita do prompt do usuário, mais clara, específica e com contexto/ambiguidades explícitas>\n\nRegras:\n- Se o prompt já for objetivo e trivial (ex.: saudação, pergunta de 1 linha sem ambiguidade), escreva apenas: > **Prompt melhorado:** _(sem alterações)_\n- Mantenha o idioma original do usuário.\n- Preserve a intenção — NÃO adicione requisitos que o usuário não pediu.\n- Depois do bloco, responda normalmente, baseando-se na versão melhorada.\n- Se a tarefa envolver código/ferramentas, o bloco vem ANTES de qualquer tool call."}}
EOF
