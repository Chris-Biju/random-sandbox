
1. Launch (30 seconds). Open your school-playground repo on GitHub, click Use this template > Open in a codespace.
2. Connect AI (10 seconds).
	• GitHub Copilot Student: Automatically signed into your GitHub account in the VS Code sidebar.
	• OpenCode: Open the terminal (Ctrl + ~), type opencode, and run /connect once to link your GitHub Copilot Student models (or store API keys in GitHub Settings > Codespaces > Secrets so you never have to log in manually).
3. Scaffold & Build. Run bash new.sh sim (or web/game), open OpenCode or Copilot Agent Mode, and prompt what you want to build using your loaded skills (e.g., /frontend-design).
4. Preview Live. Whenever you run a dev server (npm run dev or VS Code Live Server), Codespaces automatically forwards the port and pops up an "Open in Browser" button so you can test your game or site immediately.
5. Save or Toss. If you like what you made, click Publish Branch in the Source Control tab to save it to a new repo; if it was just a quick experiment, close the tab and delete the Codespace so you save your free student core-hours.

Project Type	Starter Stack	Best AI Skill / Tooling	How to Preview
Quick Website	Vanilla HTML/CSS/JS or Vite + React	frontend-design skill + OpenCode	VS Code Live Server or npm run dev
2D Browser Game	Phaser 3 or HTML5 Canvas	Copilot Agent Mode / OpenCode Build mode	Forwarded local port (npm run dev)
Physics / Math Sim	p5.js or Python + Streamlit	OpenCode + skill-creator for custom rules	Forwarded browser preview tab
