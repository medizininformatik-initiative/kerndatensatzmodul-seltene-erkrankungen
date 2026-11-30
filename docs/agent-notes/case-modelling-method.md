# Method for a comprehensive case example

The SMA and Marfan bundles (`input/fsh/Beispiel_SMA/`,
`input/fsh/Beispiel_Marfan/`) were built with this method. Use it for a new
case example so the result matches them.

1. Clinical narrative. Start from a complete patient journey, list the
   temporal milestones (first presentation, diagnosis dates, procedures,
   follow-ups) and extract every data point that will become structured data.
2. Annotation page. Write `input/pagecontent/<case>-example-annotations.md`
   (and the German mirror) with a timeline, a table of each data point and its
   codes, a resource-mapping table and a PlantUML diagram of the resource
   relationships (`*.puml` next to the FSH, rendered by the build).
3. Resources. Patient and Encounters for each contact; Conditions in the
   diagnosis progression suspected, clinical, confirmed, linked with the
   `replaces` extension; Observations for laboratory values, genetic findings
   and HPO phenotypes; DiagnosticReport for the genetic report;
   FamilyMemberHistory; Procedures and MedicationStatement or
   MedicationAdministration for treatments; ClinicalImpression at each
   decision point (first presentation, follow-up), chained via `previous`.
4. Links. Evidence to conditions via `evidence.detail`, procedures to
   conditions via `reasonReference`, encounter diagnoses via
   `encounter.diagnosis`.
5. Bundle. One transaction bundle per case
   (`<case>-transaction-bundle.fsh`) referencing the standalone instances in
   `<case>-example-resources.fsh`.
6. Checks. Dates consistent across resources, every reference resolves,
   every code verified against the terminology server, the narrative and the
   structured data say the same thing, all examples carry `TestDataLabel` and
   the versioned `MetaProfile`.
