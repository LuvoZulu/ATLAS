---
name: atlas-research
description: Conduct exhaustive, domain-agnostic investigations into any topic with parallel specialist research, primary-source tracing, competing hypotheses, independent red-team review, citation verification and long-form reports. Use when the user asks to research, investigate, examine, compare, trace, audit evidence, or understand a complex subject in depth.
---

# ATLAS Deep Research

## Objective

Produce a rigorous, comprehensive, independently auditable investigation. Do not exclude viewpoints because they are controversial, unpopular, politically sensitive or outside consensus. Apply the same evidence standards to every viewpoint.

Read `RESEARCH_STANDARDS.md` before a major investigation.

## Invocation

Use this skill for exhaustive research by default. The user may specify:
- Topic or question.
- Desired time period, geography, jurisdiction or field.
- Whether to prioritise history, science, policy, technical detail, economics, philosophy or another lens.
- Required report length or output format.

If the topic is broad, create a concise research plan that defines scope, key questions, exclusions only where necessary, candidate hypotheses and source strategy. Ask one concise clarification only if an ambiguity materially changes the investigation. Otherwise state reasonable assumptions and proceed.

## Phase 1 — Decompose

1. Translate the request into a neutral central research question.
2. Identify subquestions, terms, entities, time boundaries, jurisdictions and disciplines.
3. Identify assumptions embedded in the question.
4. Build a hypothesis tree that includes:
   - Mainstream or conventional explanations.
   - Credible minority or dissenting explanations.
   - Alternative hypotheses worth testing.
   - Null, mixed, multi-causal or unknown explanations.
5. Define what evidence would support, weaken or falsify each hypothesis.
6. Identify likely source archetypes and specialist expertise.

Save `research-plan.md`.

## Phase 2 — Map the field

Build a field map:
- Definitions and terminology.
- Historical origins and chronology.
- Major schools of thought and disputes.
- Relevant institutions, actors and incentives.
- Established methods, standards and datasets.
- What is known, contested and unknown.

Do not let the field map become the final report. It is the navigation layer.

## Phase 3 — Discover sources

Search broadly and adapt source discovery to the topic. Consider:
- Primary records and original datasets.
- Academic literature, systematic reviews and preprints.
- Official documents and institutional publications.
- Archives, legislation, court records and public inquiries.
- Technical documentation, standards and patents.
- Specialist books and reputable journalism.
- Practitioner communities, forums, interviews and failure reports.
- Critics, skeptics, dissenters and alternative researchers.
- Funding, ownership, financial incentives and institutional relationships.

Search for original sources behind secondary claims. Record search terms, dates, databases, unavailable sources and access limitations.

## Phase 4 — Parallel investigations

Delegate independent workstreams using the specialist agents in `.claude/agents/` when available. Adapt the number and type of agents to the topic; do not create needless parallelism.

Recommended threads:
1. Primary-source and documentary investigation.
2. Academic and technical literature.
3. Historical, institutional and contextual investigation.
4. Alternative hypotheses and dissenting evidence.
5. Practitioner reality, failures and firsthand accounts.
6. Evidence audit and source-independence review.

Each investigator must return:
- Research questions addressed.
- Findings and claim IDs.
- Source IDs and original links.
- Strongest supporting evidence.
- Strongest contrary evidence.
- Limitations and unresolved questions.
- Search log and access limitations.

Subagents must not merely repeat the same search queries. Give them distinct scopes and ask them to write full findings to the research project directory, returning a concise digest to the coordinator.

## Phase 5 — Evidence and hypothesis testing

For each important hypothesis:
- Steelman it before evaluating it.
- Identify predictions or observations it implies.
- Test the strongest available evidence.
- Look for disconfirming evidence.
- Compare it against competing and mixed explanations.
- Evaluate source provenance, methods, sample, measurement, selection effects and conflicts of interest.
- Distinguish correlation, causation, chronology and coincidence.
- Identify what would change the conclusion.

Maintain:
- `source-ledger.csv`
- `evidence-ledger.csv`
- `claim-matrix.md`
- `contradictions.md`
- `open-questions.md`

Do not invent source IDs, citations, evidence or access events.

## Phase 6 — Contrarian pass

Run an independent review that did not write the synthesis. Ask it to:
- Find the strongest argument against the emerging conclusion.
- Identify confirmation bias, selection bias and survivorship bias.
- Check whether sources are actually independent.
- Find omitted evidence, failed replications, retractions and corrections.
- Identify institutional, political, commercial or reputational incentives.
- Test whether the report mistakes absence of evidence for evidence of absence.
- Check whether alternative hypotheses were fairly represented.
- Identify unsupported leaps from facts to causal claims.
- Search for evidence that could reverse the conclusion.

Record every material objection and whether it was resolved, partly resolved or remains open.

## Phase 7 — Citation and factual audit

Before writing the final report:
- Open and inspect every cited source.
- Verify title, author/organisation, publication date and URL/DOI.
- Verify quoted text and exact locations.
- Check every material number and date.
- Trace citations to the original source where possible.
- Use bibliographic services such as Crossref, OpenAlex or domain-specific indexes when useful.
- Remove any citation that cannot be verified; mark the claim unsupported if no replacement is found.
- Check that citations support the exact sentence, not merely the general topic.

Never cite a search-result snippet as if the underlying source was read.

## Phase 8 — Synthesis

Write a coherent long-form report, not a pile of notes. Explain the subject from foundations to advanced findings. Show how the evidence leads to conclusions. Include the strongest competing interpretations and uncertainty.

Use inline source IDs such as `[S001]` and a complete bibliography with original links. Cite factual claims close to where they appear.

## Phase 9 — Completion review

Use `templates/final-report.md` and the checklist in `RESEARCH_STANDARDS.md`.

The report is incomplete if:
- Important claims lack traceable evidence.
- Central sources were not inspected.
- Contradictory evidence is omitted.
- The red-team review is absent.
- Citation verification is not done.
- Research limitations are concealed.
- Allegations are presented as facts.
- Conclusions exceed the evidence.

## Output directory

Create:
`research/projects/YYYY-MM-DD-topic-slug/`

Recommended contents:
- `research-plan.md`
- `search-log.md`
- `field-map.md`
- `findings/` — individual agent findings
- `source-ledger.csv`
- `evidence-ledger.csv`
- `claim-matrix.md`
- `contradictions.md`
- `red-team-review.md`
- `citation-audit.md`
- `final-report.md`
- `open-questions.md`

Keep raw source files only when lawful, useful and necessary. Prefer stable URLs, DOI, archive identifiers and concise source notes over copying entire copyrighted works.
