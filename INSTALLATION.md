# ATLAS Installation — Windows / PowerShell

## 1. Prerequisites

Check:

```powershell
git --version
node --version
npm --version
claude --version
claude doctor
```

Install Git for Windows, Node.js 18+ and Claude Code if missing. Anthropic's Windows setup supports native Windows with Git Bash or WSL. Do not run Claude Code with blanket permission bypasses.

## 2. Run installer

Open PowerShell in the extracted ATLAS directory:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\install.ps1
```

The installer clones:
- `violetanvil/claude-deep-research`
- `hec-ovi/research-skill`

It then asks the skills.sh CLI to install selected KalarisLabs research skills for Claude Code.

## 3. Verify

```powershell
Get-ChildItem .claude\skills
Get-ChildItem .claude\agents
```

Restart Claude Code, launch it in this folder and try:

```text
/atlas-research "Research the history and competing explanations of [topic]"
```

The hec-ovi skill may also expose `/research`; the violetanvil skill can be triggered by natural-language research requests. ATLAS is the coordinator and final-report contract.

## 4. Optional: install Kalaris skills manually

```powershell
npx skills add KalarisLabs/research-agent-skills --skill literature-review paper-lookup citation-verification systematic-review-prisma scientific-critical-thinking --agent claude-code --yes
```

Use the repository's current README if the CLI syntax changes. Avoid `--all` initially: a huge collection of irrelevant skills adds clutter and overlap.

## 5. Optional: use plugin marketplace for hec-ovi instead of direct clone

If you prefer Claude Code's plugin system, use these commands inside Claude Code:

```text
/plugin marketplace add hec-ovi/research-skill
/plugin install research@research-skill
/reload-plugins
```

Do not install both the direct-clone and marketplace copies of the same hec-ovi skill. Pick one route.

## 6. Optional MCP integrations

MCP is an integration protocol, not a guarantee of source quality. Add a search, browser or scholarly MCP server only after reviewing:
- Publisher and maintainer.
- Repository activity and license.
- Tool permissions and filesystem access.
- Network destinations and telemetry.
- Credential handling and environment variables.
- Whether the server fetches full source content or only snippets.
- Whether it can write, execute code or trigger external actions.

Start with built-in Claude Code search/fetch tools. Add a scholarly API connector only when a topic requires it. Never paste API keys into prompts or commit them to Git.
