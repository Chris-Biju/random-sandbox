#!/bin/bash
set -e

# 1. Install OpenCode CLI
curl -fsSL https://opencode.ai | bash

# 2. Install Matt Pocock's skills (Grill Me & Diagnosing Bugs)
npx -y skills add mattpocock/skills --skill grill-me -g -y
npx -y skills add mattpocock/skills --skill diagnosing-bugs -g -y

# 3. Install Anthropic's skills (Frontend Design, Webapp Testing & Skill Creator)
npx -y skills add anthropics/skills --skill frontend-design -g -y
npx -y skills add anthropics/skills --skill webapp-testing -g -y
npx -y skills add anthropics/skills --skill skill-creator -g -y

# 4. Install Playwright dependencies so webapp-testing can launch a real browser
pip install playwright
playwright install chromium --with-deps
