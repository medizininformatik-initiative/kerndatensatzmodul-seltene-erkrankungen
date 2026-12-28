# LOINC answer lists, enumerated

Twelve ValueSets `http://loinc.org/vs/LL…`: the answer lists the profiles of HL7 Clinical
Genomics Reporting 3.0.0 bind to. The variant examples of this module are instances of
`MII_PR_MolGen_Variante`, which inherits these bindings (result present/absent, allelic
state, genomic source class, reference assembly and others).

**Why they are here.** LOINC defines an answer list by the filter `LIST`. The terminology
server the validation runs against does not implement that filter, so every element bound
to one of these lists fails with "There is no declared filter called LIST on code system
http://loinc.org". Each file therefore enumerates the codes of its list in `compose` and
keeps the expansion it was derived from. The folder is passed to the HL7 Java validator
with `-ig` (`.github/workflows/validation.yml`), so the bound values are checked against
the lists without the server having to evaluate the filter.

**Where they come from.** Copied unchanged from the Molecular Genetics module
(`kerndatensatzmodul-GenetischeTests`, `validation/loinc-answer-lists/`, commit
`27a7bdf990`), generated there against LOINC 2.83 on 2026-12-18. LOINC 2.83 was the
current version on tx.fhir.org and the only one on the validation server on 2026-12-28.

**What they are not.** They are not artifacts of this module: the folder lies outside
`input/`, so neither SUSHI nor the IG Publisher sees it and nothing of it enters the
package. The canonical URLs belong to LOINC.

**Updating.** When LOINC moves, run
`python3 validation/loinc-answer-lists/update.py <LOINC version>` and commit the result.
The script fetches the expansions from tx.fhir.org and stops if the server answers with
another LOINC version. The version has to be given: the expansion manifest of this module
carries no LOINC pin the script could read.
