# devstyle

> One-stop setup for high-efficiency **Agent Skills (`SKILL.md`)**, CLI token compressors, skill security scanners, architecture diagramming, and UI/Testing toolkits across **Zed**, **Google Antigravity**, and **OpenCode**.

---

## Included Skills & Tools (14 Core + 3 Optional Add-Ons)

| Sl. No. | Category | Skill / Tool | Source / Package | Purpose |
| :---: | :--- | :--- | :--- | :--- |
| 1 | **Token & Context** | **RTK** *(CLI)* | `rtk-ai/rtk` | Compresses terminal output by 60–90% |
| 2 | **Token & Context** | **Caveman** | `JuliusBrussee/caveman` | Cuts agent output tokens by ~75% |
| 3 | **Token & Context** | **Graphify** *(CLI + Skill)* | `Graphify-Labs/graphify` | Maps codebases into a queryable knowledge graph |
| 4 | **Token & Context** | **Context7** | `upstash/context7` | Fetches live, version-accurate library documentation |
| 5 | **Workflow & Code** | **Superpowers** | `obra/superpowers` | Enforces spec → plan → TDD → review workflows |
| 6 | **Workflow & Code** | **Matt Pocock's Skills** | `mattpocock/skills` | `grill-me`, TDD, PRD planning, and engineering workflows |
| 7 | **Workflow & Code** | **Ponytail** | `DietrichGebert/ponytail` | YAGNI & minimal-complexity senior engineer rules |
| 8 | **Docs & Diagrams** | **SeeCode** | `Aryanutkarsh/seecode` | Generates animated, interactive architecture & system diagrams from code |
| 9 | **Testing & QA** | **Webapp Testing** | `anthropics/skills` | Automated browser UI testing & visual verification |
| 10 | **Security** | **Strix** *(CLI + Skills)* | `usestrix/strix` | Autonomous dynamic penetration testing & vulnerability fixes |
| 11 | **Skill Security** | **SkillSpector** *(CLI + Skill)* | `NVIDIA/SkillSpector` | Scans third-party `SKILL.md` & MCP servers for prompt injection & supply-chain risks |
| 12 | **UI & Design** | **Frontend Design** | `anthropics/skills` | Anthropic's official high-craft frontend design skill |
| 13 | **UI & Design** | **Impeccable** | `pbakaus/impeccable` | Design vocabulary (`audit`, `polish`, `critique`) & 62-rule anti-slop detector |
| 14 | **UI & Design** | **unslop-anything** | `erkamyaman/unslop-anything` | Static AST/code UI & UX flaw detector for web & mobile (SwiftUI, Compose, Flutter, RN) |
| 15 | **Demo Toolkit** *(Opt.)* | **Product Demo Agent Toolkit** | `@chapterdev/product-demo-agent-toolkit` | Records synced product demo videos with smooth cursor, zoom & voiceover |
| 16 | **Mobile QA** *(Opt.)* | **Mobile Agent Testers** | `pierridotite/mobile-agent-testers` | Parallel AI persona testing on iOS/Android emulators via GitHub Actions |
| 17 | **UI MCP** *(Opt.)* | **MotionSites.ai MCP** | `@motionsites/mcp-server` | Animated web sections & landing-page primitives |

---

## Option 1: One-Line Automated Installer (Recommended)

Installs the CLI tools (`rtk`, `graphify`, `strix`, `skillspector`), links all **11 global Agent Skill packs** across **Zed**, **Google Antigravity**, and **OpenCode**, and prompts to optionally configure **Product Demo Agent Toolkit** and **MotionSites.ai MCP** without overwriting existing config files.

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/Jayanth0721/devstyle/main/install.ps1 | iex
```

### macOS & Linux (Bash / Zsh)
```bash
curl -fsSL https://raw.githubusercontent.com/Jayanth0721/devstyle/main/install.sh | bash
```

---

## Option 2: Quick Import in Zed (Import from URL)

In **Zed**, open **Agent Settings → Skills → Import from URL** and paste any of these direct `.md` blob links:

* **Frontend Design (Anthropic):**
  `https://github.com/anthropics/skills/blob/main/skills/frontend-design/SKILL.md`
* **Webapp Testing (Anthropic):**
  `https://github.com/anthropics/skills/blob/main/skills/webapp-testing/SKILL.md`
* **Caveman (Output Compression):**
  `https://github.com/JuliusBrussee/caveman/blob/main/skills/caveman/SKILL.md`
* **SeeCode (Interactive Architecture Diagrams):**
  `https://github.com/Aryanutkarsh/seecode/blob/main/skills/seecode/SKILL.md`
* **unslop-anything (Web & Mobile UI Audit):**
  `https://github.com/erkamyaman/unslop-anything/blob/main/skills/unslop-anything/SKILL.md`
* **SkillSpector (Skill Security Scanner):**
  `https://github.com/NVIDIA/SkillSpector/blob/main/skills/skill-inspector/SKILL.md`
* **RTK (Terminal Token Compressor):**
  `https://github.com/rtk-ai/rtk/blob/develop/CLAUDE.md`
* **Graphify (Codebase Graph):**
  `https://github.com/Graphify-Labs/graphify/blob/v8/graphify/skill.md`

*(Note: For **RTK**, **Graphify**, **Strix**, and **SkillSpector**, also install their CLI binaries below so Zed's terminal tool can execute them).*

---

## Option 3: Manual Multi-IDE Setup (Windows, macOS, Linux)

### Prerequisites
* **Node.js 18+** (for `npx skills` and MCP servers)
* **Python 3.12 / 3.13 & `uv`** (for `graphify`, `strix-agent`, and `skillspector`)
* **Docker** *(optional, required only when running local `strix` security sandboxes)*

### Windows (PowerShell)
```powershell
winget install rtk-ai.rtk
uv tool install graphify
uv tool install strix-agent
uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git

npx skills add anthropics/skills@frontend-design -g
npx skills add anthropics/skills@webapp-testing -g
npx skills add upstash/context7 -g
npx skills add obra/superpowers -g
npx skills add mattpocock/skills -g
npx skills add DietrichGebert/ponytail -g
npx skills add Aryanutkarsh/seecode -g
npx skills add usestrix/strix -g
npx skills add NVIDIA/SkillSpector -g
npx skills add JuliusBrussee/caveman -g
npx skills add erkamyaman/unslop-anything -g
npx impeccable install --scope=global
```

### macOS (Terminal / Homebrew)
```bash
brew install rtk
uv tool install graphify
uv tool install strix-agent
uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git

npx skills add anthropics/skills@frontend-design -g
npx skills add anthropics/skills@webapp-testing -g
npx skills add upstash/context7 -g
npx skills add obra/superpowers -g
npx skills add mattpocock/skills -g
npx skills add DietrichGebert/ponytail -g
npx skills add Aryanutkarsh/seecode -g
npx skills add usestrix/strix -g
npx skills add NVIDIA/SkillSpector -g
npx skills add JuliusBrussee/caveman -g
npx skills add erkamyaman/unslop-anything -g
npx impeccable install --scope=global
```

### Linux (Bash / Zsh)
```bash
curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
uv tool install graphify
uv tool install strix-agent
uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git

npx skills add anthropics/skills@frontend-design -g
npx skills add anthropics/skills@webapp-testing -g
npx skills add upstash/context7 -g
npx skills add obra/superpowers -g
npx skills add mattpocock/skills -g
npx skills add DietrichGebert/ponytail -g
npx skills add Aryanutkarsh/seecode -g
npx skills add usestrix/strix -g
npx skills add NVIDIA/SkillSpector -g
npx skills add JuliusBrussee/caveman -g
npx skills add erkamyaman/unslop-anything -g
npx impeccable install --scope=global
```

---

## Optional Add-Ons: Demo Toolkit, Mobile QA & UI MCP

### 1. Product Demo Agent Toolkit (Local Launch Videos)
Choose **`y`** during automated install or run manually to record browser product demos with natural cursor movement, auto-zoom, and synced voiceovers:
```bash
npx @chapterdev/product-demo-agent-toolkit setup
```

### 2. Mobile Agent Testers (CI Mobile QA)
For React Native, Flutter, iOS, or Android repos, run parallel AI persona testers on GitHub Actions emulators without writing test scripts:
* Repo & Workflow Setup: [`pierridotite/mobile-agent-testers`](https://github.com/pierridotite/mobile-agent-testers)

### 3. MotionSites.ai MCP (Animated Web Sections)
During automated install (`install.ps1` / `install.sh`), choose **`y`** when prompted to automatically merge **MotionSites.ai MCP** into **Google Antigravity** (`~/.gemini/antigravity/mcp_config.json`) and **OpenCode** (`~/.config/opencode/opencode.json`).

To add it to **Zed**, open User `settings.json` (`Ctrl+Shift+P` → `zed: open settings file`) and add under `"context_servers"`:

```json
"context_servers": {
  "motionsites": {
    "command": "npx",
    "args": ["-y", "@motionsites/mcp-server"],
    "env": {
      "MOTIONSITES_API_KEY": "YOUR_MOTIONSITES_API_KEY"
    }
  }
}
```

---

## Quick Verification & Trigger Cheat Sheet

| Sl. No. | Tool / Skill | How to Trigger / Verify | What It Does |
| :---: | :--- | :--- | :--- |
| 1 | **RTK** | Run `rtk gain` in terminal | Shows token compression savings |
| 2 | **Caveman** | Type `/caveman` or `/ultracave` in chat | Switches replies to ultra-terse mode |
| 3 | **Graphify** | Run `/graphify .` in your repo | Builds and queries your codebase graph |
| 4 | **Context7** | Ask agent to *"use context7 docs for..."* | Pulls live, version-accurate library docs |
| 5 | **Superpowers** | Ask agent to *"brainstorm and plan..."* | Enforces spec → plan → TDD → review |
| 6 | **Matt Pocock** | Ask agent to `grill-me` on your plan | Stress-tests architecture & edge cases |
| 7 | **Ponytail** | Active automatically on code edits | Enforces YAGNI & minimal complexity |
| 8 | **SeeCode** | Ask agent to *"diagram the architecture with seecode"* | Generates interactive HTML/SVG/MP4 system diagrams |
| 9 | **Webapp Testing** | Ask agent to *"test the running app in browser"* | Launches browser checks & screenshots |
| 10 | **Strix** | Run `strix -t ./` or ask for a security scan | Runs dynamic autonomous vulnerability checks |
| 11 | **SkillSpector** | Run `skillspector scan <repo-or-dir> --no-llm` | Audits third-party skills for prompt injection & malware |
| 12 | **Frontend Design** | Ask agent to *"build a landing page / UI..."* | Generates high-craft, non-generic layouts |
| 13 | **Impeccable** | Ask agent to `audit`, `polish`, or `critique` UI | Runs 62-rule anti-slop & UI/UX craft checks |
| 14 | **unslop-anything** | Type `/unslop-anything review` or `treat` | Static AST/code UX & accessibility audit (Web + Mobile) |

---

## Author
* **Jayanth** — [@Jayanth0721](https://github.com/Jayanth0721)
