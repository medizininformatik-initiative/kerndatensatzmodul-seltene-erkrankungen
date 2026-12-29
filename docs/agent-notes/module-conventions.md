# Module conventions: Seltene Erkrankungen

## Identity

- Package `de.medizininformatikinitiative.kerndatensatz.seltene`, canonical
  `https://www.medizininformatik-initiative.de/fhir/ext/modul-seltene`,
  IG id `mii-ig-seltene`. Published canonicals are never changed.
- Identifier scheme: profiles `mii-pr-seltene-<name>`, extensions
  `mii-ex-seltene-<name>`, value sets `mii-vs-seltene-<name>`, code systems
  `mii-cs-seltene-<name>`, examples `mii-exa-seltene-<name>`, FSH names
  `MII_PR_Seltene_<Name>`. The earlier `-se-` / `MII_PR_SE_` scheme was
  refactored away (see `REFACTORING-SE-TO-SELTENE.md` in the repo root);
  do not reintroduce it.
- The example patient is `mii-exa-seltene-patient` (conforms to the base
  module's Patient profile). Never reference a bare `Patient/example`.

## Layout

FSH files are grouped by clinical topic under `input/fsh/AnamneseDiagnostik/`
(`Untersuchung`, `Observations`, `TherapienStudien`) with value sets and
code systems for a topic kept next to the profiles that bind them. Module-wide
terminology lives in `input/fsh/valuesets/` and `input/fsh/codesystems/`; the
two case bundles live in `input/fsh/Beispiel_SMA/` and
`input/fsh/Beispiel_Marfan/` with their PlantUML diagrams. `input/fsh/todo.txt`
is a 2024 planning note, not a work list.

## Inheritance decisions

- Clinical diagnosis and genetic diagnosis are separate profiles, both on
  MII_PR_Diagnose_Condition. The IG page `clinical-genetic-diagnosis-guide.md`
  explains the split for implementers; keep code and page in step.
- Symptom_Condition inherits from the Symptom module's condition profile
  (dependency `kerndatensatz.symptom`), HPO assessments are Observations.
- Familienanamnese inherits from the MolGen family-history profile.
- Therapy: Therapieplan on CarePlan, Therapieempfehlung on the Medikation
  module's MedicationRequest, non-drug recommendation on ServiceRequest,
  performed therapy on Procedure, study enrolment request on ServiceRequest,
  register participation on ResearchSubject.
- Measurements (BMI, head/waist/hip circumference, perinatal values) are
  plain Observation profiles; Kopfumfang builds on the German base vital-sign
  profile.

## Logical model

`input/fsh/mii-lm-seltene.fsh` holds the dataset and two Mapping blocks
(NARSE register, ERDRI-CDS). Its canonical ends in `/LogicalModel/Seltene`
because element paths derive from the last canonical segment and eld-20
forbids hyphens there; the resulting single publisher message is declared via
`special-url` in `sushi-config.yaml`. The dataset table on the logical-model
page is generated from the SUSHI snapshot by `scripts/generate-lm-table.py`.

## Generated page content

Between `BEGIN GENERATED` / `END GENERATED` markers in `profiles.md`,
`extensions.md`, `value-sets.md`, `code-systems.md` and `logical-models.md`
(both language trees) the content comes from `scripts/generate-artifact-lists.py`
and `scripts/generate-lm-table.py`. Run them after SUSHI, never edit the blocks.
Hand-written text outside the markers is preserved.

## Terminology

Coding preference for rare-disease data: ICD-10-GM for diagnoses, ORPHA codes
for the specific rare disease, SNOMED CT for findings and procedures, LOINC for
laboratory observations, HPO for phenotypic abnormalities, OPS for German
procedures. The IG page `coding-best-practices.md` is the implementer-facing
version. Value-set displays are verified with `scripts/verify-valueset-codes.py`
against tx.fhir.org; the newborn-screening value sets are regenerated with
`scripts/generate-nbs-valuesets.py` (needs a local Snowstorm with the
LOINC-SNOMED edition, see the script header).
