#!/bin/bash
# 1. Install OpenCode CLI
curl -fsSL https://opencode.ai | bash

# 2. Create the global OpenCode skills directory
mkdir -p ~/.config/opencode/skills

# 3. Install popular skills (e.g., Anthropic's frontend-design & skill-creator)
npx -y skills add https://github.com/anthropics/skills --skill frontend-design -g
npx -y skills add https://github.com/anthropics/skills --skill skill-creator -g
