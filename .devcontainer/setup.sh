#!/bin/bash
set -e

# 1. Install system dependencies (Node/npm, Python/pip, curl, git)
apt-get update
apt-get install -y curl git ca-certificates nodejs npm python3 python3-pip

# 2. Install OpenCode CLI globally via npm
npm install -g @opencode/cli

# 3. Install Matt Pocock's skills (Grill Me & Diagnosing Bugs)
npx -y skills add mattpocock/skills --skill grill-me -g -y
npx -y skills add mattpocock/skills --skill diagnosing-bugs -g -y

# 4. Install Anthropic's skills (Frontend Design, Webapp Testing & Skill Creator)
npx -y skills add anthropics/skills --skill frontend-design -g -y
npx -y skills add anthropics/skills --skill webapp-testing -g -y
npx -y skills add anthropics/skills --skill skill-creator -g -y

# 5. Install Playwright & Chromium for browser testing
pip3 install --break-system-packages playwright
playwright install chromium --with-deps
