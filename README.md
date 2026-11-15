# ATLAS — Claude Code Deep Research System

**ATLAS** means **Autonomous Thorough Literature, Analysis & Source Research**.

This starter kit creates a domain-agnostic research workspace for Claude Code. It combines:
- `violetanvil/claude-deep-research` — discovery-driven research, parallel investigations and independent red-team review.
- `hec-ovi/research-skill` — persistent research memory and contrarian investigation.
- Selected `KalarisLabs/research-agent-skills` — specialist literature review and citation verification skills.
- ATLAS-specific instructions, specialist subagents, report templates, source/evidence ledgers and validation checklists.

It is designed for long-form reports with traceable citations and original sources.

## Important limits

"Unrestricted" here means no topic is excluded merely for being controversial, unpopular, politically sensitive or contrary to consensus. It does **not** mean bypassing Claude's model/platform safeguards, violating access controls, fabricating evidence, or treating allegations as facts. Research must remain evidence-led.

A skill cannot guarantee exhaustive coverage of the entire internet or access to paywalled, deleted, private or unavailable material. Reports must disclose search limits, unavailable sources, uncertainty and remaining gaps.

## Recommended setup

Use the system in its own folder, not inside a software project:

```powershell
# Example
New-Item -ItemType Directory -Force "$HOME\Documents\Research\ATLAS" | Out-Null
Set-Location "$HOME\Documents\Research\ATLAS"
# Extract this ZIP here, preserving its folders.
.\install.ps1
```

Prerequisites:
- Claude Code installed and authenticated.
- Git for Windows.
- Node.js 18+ and npm/npx for the skills.sh installer.
- Internet access.
- A Claude Code model/account configuration that supports subagents and the tools you intend to use.

Anthropic's current Windows guidance supports native Windows with Git Bash or WSL. Run `claude doctor` if setup is uncertain.

## Installation

From the extracted ATLAS root:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\install.ps1
```

The script:
1. Checks Git, Node.js, npm and Claude Code.
2. Creates the ATLAS folder structure.
3. Clones the two general research skills into `.claude/skills/`.
4. Installs selected KalarisLabs skills for Claude Code.
5. Does not overwrite existing cloned repositories.

If an installation step fails, read the error and install that component manually using the commands in `INSTALLATION.md`.

Restart Claude Code after installing new skills. Then launch it from the ATLAS directory:

```powershell
claude
```

## First use

Inside Claude Code:

```text
/atlas-research "Investigate [your topic] from first principles. Use maximum depth."
```

Or use the natural-language trigger:

```text
Conduct an exhaustive ATLAS investigation into [topic]. Do not exclude perspectives merely because they are controversial or outside mainstream consensus. Trace important claims to original sources, investigate competing explanations, run an independent red-team review, verify citations, and produce a long-form report.
```

The skill should first create a research plan for broad or ambiguous topics. You can tell it to proceed autonomously when the scope is clear.

## Project structure

```text
ATLAS/
├── CLAUDE.md
├── install.ps1
├── INSTALLATION.md
├── RESEARCH_STANDARDS.md
├── .claude/
│   ├── agents/
│   │   ├── atlas-primary-source.md
│   │   ├── atlas-literature.md
│   │   ├── atlas-alternative-hypotheses.md
│   │   ├── atlas-practitioner.md
│   │   ├── atlas-evidence-auditor.md
│   │   ├── atlas-red-team.md
│   │   └── atlas-synthesis.md
│   └── skills/
│       └── atlas-research/
│           └── SKILL.md
├── templates/
│   ├── research-plan.md
│   ├── final-report.md
│   ├── source-ledger.csv
│   ├── evidence-ledger.csv
│   └── claim-matrix.md
└── research/
    ├── projects/
    └── library/
```

The installer clones third-party skills into `.claude/skills/deep-research` and `.claude/skills/research-memory`. KalarisLabs skills are installed separately by the skills.sh CLI.

## Research workflow

1. Scope and decompose the question.
2. Map the field, terminology, history and relevant disciplines.
3. Build a hypothesis tree, including mainstream, minority and alternative hypotheses.
4. Discover source types appropriate to the topic.
5. Run independent parallel investigations.
6. Trace material claims to primary sources.
7. Search for disconfirming evidence and competing explanations.
8. Assess source independence, incentives, methods and limitations.
9. Run a separate red-team review.
10. Verify citations and factual claims.
11. Synthesize a long-form report and archive all research artifacts.

See `RESEARCH_STANDARDS.md` for the mandatory evidence rules.

## Tooling strategy

Start with Claude Code's available web search/fetch capabilities. Add external MCP servers only when a concrete research gap justifies them. MCP servers are executable integrations: inspect their source, permissions, network destinations and credential handling before enabling them.

Useful public scholarly data services to consider when relevant:
- Crossref — DOI and bibliographic metadata.
- OpenAlex — scholarly works, authors, institutions and concepts.
- arXiv — preprints in relevant technical fields.
- PubMed / Europe PMC — biomedical literature.
- Semantic Scholar — scholarly discovery.
- Official statistical agencies, courts, legislatures, archives and central banks — domain-specific primary evidence.

Do not treat any one search engine or database as complete.

## Validation checklist

Before trusting an ATLAS report, check:
- [ ] Research question and scope are explicit.
- [ ] Search strategy, date range and limitations are recorded.
- [ ] Important claims have source IDs and working URLs.
- [ ] Primary sources were sought for central claims.
- [ ] Sources are genuinely independent where independence is claimed.
- [ ] Contradictory and disconfirming evidence is included.
- [ ] Alternative explanations are represented fairly.
- [ ] Allegations, interpretations and established facts are distinguished.
- [ ] Dates, quotations, numbers and citations were verified.
- [ ] Red-team objections are answered or left visibly unresolved.
- [ ] Confidence is calibrated and explained.
- [ ] Open questions and research gaps are disclosed.

## Updating

Review third-party repositories before updating them. Read their changelogs and inspect diffs; do not blindly run arbitrary install scripts or grant broad permissions.
