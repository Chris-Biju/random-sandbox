# Random Sandbox — some random quick playground/sandbox thing

A ready-to-launch GitHub Codespaces template pre-configured with **GitHub Copilot**, **OpenCode**, **custom agent skills**, **MCP servers**, and **one-command project starters**. Designed to spin up in under a minute so you can jump straight into building websites, games, and simulations during short breaks.

---

## ⚡ Quick Startup Guide

1. **Spin up a Codespace:**
   * Click **Use this template** → **Open in a codespace** at the top of this repository.
   * Wait ~30–60 seconds for the container to boot and run `.devcontainer/setup.sh` automatically.
2. **Open the Terminal:**
   * Press ``Ctrl + ` `` (or `Ctrl + ~`) to open the bottom terminal panel.
3. **Connect Your AI:**
   * **GitHub Copilot:** Automatically signed in via the VS Code sidebar (`Ctrl + Alt + I` / `Cmd + Ctrl + I`).
   * **OpenCode:** Type `opencode` in the terminal, run `/connect`, and select **GitHub Copilot** (or ensure your API keys are stored in **GitHub Settings → Codespaces → Secrets**).
4. **Scaffold a Project:**
   ```bash
   bash new.sh [web | react | game | sim]
   ```
5. **Preview Live:**
   * Run `npm run dev` (or right-click `index.html` → **Open with Live Server**) and click **Open in Browser** when Codespaces forwards the port.

---

## 🛠️ Project Starters (`new.sh`)

Run `bash new.sh <category>` in the terminal to instantly generate a working project folder:

| Command | Stack Installed | Best For | How to Run |
| :--- | :--- | :--- | :--- |
| `bash new.sh web` | Vanilla HTML, CSS, JS | Fast landing pages, calculators, simple tools | Right-click `index.html` → **Open with Live Server** |
| `bash new.sh react` | Vite + React | Interactive web apps, dashboards, UI experiments | `cd app && npm run dev` |
| `bash new.sh game` | Phaser 3 + Vite | 2D arcade games, platformers, physics puzzlers | `cd game && npm run dev` |
| `bash new.sh sim` | p5.js + Vite | Creative coding, particle systems, math/physics sims | `cd sim && npm run dev` |

---

## 🤖 AI Assistants & Workflows

### 1. OpenCode (Terminal Agent)
Launch the interactive terminal UI from your project root:
```bash
opencode
```
* **Switch Modes (`Tab` key):** Toggle between **Build** (edits files & runs commands) and **Plan** (read-only brainstorming & architecture).
* **Reference Files (`@`):** Type `@filename` to pull specific files into context.
* **Switch Models (`/models`):** Swap between Claude, GPT, and Gemini models linked through your Copilot Student plan or API keys.
* **Quick One-Offs:** Run `opencode run "Explain how this physics loop works"` without entering the full TUI.

### 2. GitHub Copilot (VS Code Sidebar)
* Open Copilot Chat (`Ctrl + Alt + I` or `Cmd + Ctrl + I`).
* Switch the dropdown at the bottom of the chat box to **Agent** mode so Copilot can create files, run `new.sh`, and test code autonomously.
* Click the **Tools (wrench/sliders) icon** to toggle connected MCP servers.

---

## 🧠 Pre-Installed Skills & Plugins

All skills are automatically installed globally when the Codespace builds. Invoke them in OpenCode with `/<skill-name>` or let the agent trigger them automatically:

| Skill / Plugin | Source | Trigger / Usage | What It Does |
| :--- | :--- | :--- | :--- |
| **Superpowers** | `obra/superpowers` | Automatic / `/brainstorm` / `/write-plan` | Enforces full *Brainstorm → Plan → TDD → Build* engineering discipline |
| **Grill Me** | `mattpocock/skills` | `/grill-me` | Asks sharp clarifying questions to catch flawed assumptions before coding |
| **Diagnosing Bugs** | `mattpocock/skills` | `/diagnosing-bugs` | Builds a failing reproduction test before attempting any bug fix |
| **Frontend Design** | `anthropics/skills` | `/frontend-design` | Eliminates generic "AI-slop" layouts with intentional typography & styling |
| **Webapp Testing** | `anthropics/skills` | `/webapp-testing` | Uses Playwright to inspect UI and verify behavior in a real browser |
| **Skill Creator** | `anthropics/skills` | `/skill-creator` | Scaffolds and refines new custom `SKILL.md` workflows |
| **DCP & Notifier** | OpenCode Plugins | Automatic | Optimizes context usage (`opencode-dcp`) and alerts when tasks finish (`opencode-notifier`) |

---

## 🔌 Connected MCP Servers

Both **OpenCode** (`opencode.json`) and **GitHub Copilot** (`.vscode/mcp.json`) come pre-wired with:
* **Context7 (`context7`):** Pulls live, up-to-date library documentation (Phaser, p5.js, React, etc.) so the AI doesn't hallucinate outdated APIs.
* **Playwright (`playwright`):** Lets your AI agents open a headless Chromium browser, click buttons, check console errors, and verify your app works.
* **GitHub MCP (`github`):** Connects to GitHub's API *(requires a `GH_PAT` token saved in **GitHub Settings → Codespaces → Secrets**)*.

---

## 💡 Quick Project Ideas & Prompt Recipes

### 🌐 Small Website / Utility
* **Idea:** A study timer with custom Pomodoro intervals, lo-fi ambient sound toggles, and session stats.
* **Workflow:**
  1. Run `bash new.sh react`
  2. In OpenCode, run:
     > `/grill-me` I want to build a sleek Pomodoro study dashboard with keyboard shortcuts and local storage stats.
  3. Follow up with:
     > `/frontend-design` Build the UI using a warm, distraction-free aesthetic.

### 🎮 2D Mini-Game
* **Idea:** An endless asteroid-dodging space shooter or a gravity-flipping platformer.
* **Workflow:**
  1. Run `bash new.sh game`
  2. In OpenCode, ask:
     > Use Context7 to check Phaser 3 arcade physics docs, then build a playable endless space-dodger in `./game` with score tracking, particle explosions, and a restart screen.
  3. Verify with:
     > `/webapp-testing` Start the dev server, launch the game in Chromium, and check for any console or rendering errors.

### 🔬 Interactive Physics / Math Simulation
* **Idea:** A double-pendulum chaos visualizer, boids flocking simulation, or gravity orbit sandbox where clicking spawns new planets.
* **Workflow:**
  1. Run `bash new.sh sim`
  2. In OpenCode, ask:
     > Build an interactive p5.js gravity orbit simulator in `./sim` where dragging sets velocity vectors for new bodies, with sliders for gravity strength and trail length.

---

## 📂 Repository Directory

```text
random-sandbox/
├── .devcontainer/
│   ├── devcontainer.json   # Configures the universal Linux container, VS Code extensions (Copilot, Live Server), and startup hook
│   └── setup.sh            # Runs on container creation to install OpenCode CLI, all 5 external skills, and Playwright Chromium
├── .vscode/
│   └── mcp.json            # Configures Context7 and Playwright MCP servers for GitHub Copilot Agent Mode
├── new.sh                  # Quick-start shell script to scaffold web, react, game, or sim projects
├── opencode.json           # Configures OpenCode plugins (Superpowers, DCP, Notifier) and MCP servers (Context7, Playwright, GitHub)
├── WORKFLOW.md             # Personal notes and step-by-step workflow reference
└── README.md               # Project overview, setup guide, and usage documentation
```

---

## 🧹 Saving vs. Tossing Your Work
* **Keep it:** Open the **Source Control** tab (`Ctrl + Shift + G`), commit your changes, and click **Publish Branch** to push it to a brand-new repository.
* **Toss it:** Just close the browser tab and delete the Codespace from [https://github.com](https://github.com) to conserve your free student core-hours.
