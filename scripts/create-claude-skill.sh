#!/usr/bin/env bash

set -euo pipefail

SKILL_NAME="${1:-}"
SKILLS_DIR="${HOME}/.claude/skills"
DEST_DIR="${SKILLS_DIR}/${SKILL_NAME}"

# Validar argumento
[[ -z "$SKILL_NAME" ]] && { echo "Uso: $0 <nombre-del-skill>"; exit 1; }
[[ -d "$DEST_DIR" ]] && { echo "Error: $SKILL_NAME ya existe"; exit 1; }

# Crear directamente en destino
mkdir -p "${DEST_DIR}"/{scripts,references,assets}

# Crear SKILL.md
cat > "${DEST_DIR}/SKILL.md" << EOF
---
name: ${SKILL_NAME}
description: Skill de ${SKILL_NAME}
compatibility: Requires git, docker, jq, and access to the internet
metadata:
  author: ${USER}
  version: "1.0"
  created: $(date +%Y-%m-%d)
---

# ${SKILL_NAME}

## When to use this skill
Use this skill when...

## Capabilities
- Feature 1
- Feature 2
EOF

echo "✅ Skill '${SKILL_NAME}' creado en ${DEST_DIR}"
