@AGENTS.md

# Module notes: Seltene Erkrankungen (seltene)

- Work happens on `dev`; `main` is the release gate as AGENTS.md says. Confirm the branch before editing.
- FSH is grouped by topic, not by artifact type: `input/fsh/AnamneseDiagnostik/Untersuchung/` (diagnoses, HPO, family history), `input/fsh/AnamneseDiagnostik/Observations/` (measurements), `input/fsh/AnamneseDiagnostik/TherapienStudien/` (therapy, studies, registers); case bundles in `input/fsh/Beispiel_SMA/` and `input/fsh/Beispiel_Marfan/`; the logical model in `input/fsh/mii-lm-seltene.fsh`.
- Identifiers use `-seltene-`, never the old `-se-`. The logical-model canonical ends in `/LogicalModel/Seltene` rather than in its id on purpose; the comment in the file explains the eld-20 conflict.
- The logical model carries two Mapping blocks (NARSE, ERDRI-CDS). A new dataset element needs rows there, and the page tables are regenerated rather than edited: `scripts/generate-lm-table.py` and `scripts/generate-artifact-lists.py` rewrite the GENERATED blocks in both language trees.
- Newborn-screening value sets (`mii-vs-seltene-nbs-*`) are generated from ECL against a local LOINC-SNOMED Snowstorm by `scripts/generate-nbs-valuesets.py`; do not hand-edit them. After any value-set edit run `scripts/verify-valueset-codes.py` (display vs terminology server).
- Diagnoses are split into clinical and genetic diagnosis profiles on MII_PR_Diagnose_Condition; Symptom_Condition inherits from the Symptom module, Familienanamnese from MolGen. Conventions: `docs/agent-notes/module-conventions.md`; method for new case examples: `docs/agent-notes/case-modelling-method.md`.
- `fsh-generated/` is tracked here on purpose (the validation workflow auto-commits it); keep it out of `.gitignore`.
- Ballot feedback that belongs to another module is argued in `docs/ballot/` (birth sex belongs to the Patient profile in base, not here).
- `.claude/config.json` and the `.claude/commands/` recipes still describe the 2026 Simplifier setup; prefer the skills below and `docs/release.md`.

## Skills

- `mii-build-package`, `mii-publish-package` (human-gated, ask first), `mii-qa-reports`, `hl7de-ballot-comments` (module Seltene Erkrankungen, Jira project HDB).
- Repo-local under `.claude/skills/`: `fix-ig-export-links`, `mii-testdata-contribution`. The `fhir-ig-editor` agent in `.claude/agents/` reviews bilingual IG prose.
