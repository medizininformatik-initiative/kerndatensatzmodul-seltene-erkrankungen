Alias: $SCT = http://snomed.info/sct
Alias: $ICD10GM = http://fhir.de/CodeSystem/bfarm/icd-10-gm
Alias: $ICDO3 = http://terminology.hl7.org/CodeSystem/icd-o-3
Alias: $LNC = http://loinc.org
Alias: $HGVS = http://varnomen.hgvs.org
Alias: $UICC = https://www.uicc.org/resources/tnm
Alias: $UCUM =  http://unitsofmeasure.org
Alias: $ATC_DE = http://fhir.de/CodeSystem/bfarm/atc
Alias: $FHIR-Version = 4.0.1
Alias: $ExpandedYesNoIndicator = http://terminology.hl7.org/CodeSystem/v2-0532
Alias: $HPO = http://human-phenotype-ontology.org
Alias: $MONDO = http://purl.obolibrary.org/obo/mondo.owl
// FHIR condition related code systems
Alias: $condition-clinical = http://terminology.hl7.org/CodeSystem/condition-clinical
Alias: $condition-ver-status = http://terminology.hl7.org/CodeSystem/condition-ver-status
Alias: $condition-category = http://terminology.hl7.org/CodeSystem/condition-category
// licenses
Alias: $spdx-license = http://hl7.org/fhir/spdx-license

// MolGen module aliases
Alias: $mii-pr-molgen-familienanamnese = https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/familienanamnese
Alias: $mii-pr-molgen-variante = https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/variante
Alias: $mii-ex-molgen-verwandtschaftsgrad = https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/mii-ex-molgen-verwandtschaftsgrad
Alias: $mii-ex-molgen-verwandtschaftsverhaeltnis = https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/mii-ex-molgen-verwandtschaftsverhaeltnis
Alias: $mii-ex-molgen-familiare-linie = https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/mii-ex-molgen-familiare-linie
Alias: $mii-vs-molgen-family-member-snomed = https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/ValueSet/mii-vs-molgen-family-member-snomed

// German profile aliases
Alias: $CodingICD10GM = http://fhir.de/StructureDefinition/CodingICD10GM
Alias: $CodingAlphaID = http://fhir.de/StructureDefinition/CodingAlphaID
Alias: $icd-10-gm = http://fhir.de/ValueSet/bfarm/icd-10-gm
Alias: $alpha-id = http://fhir.de/ValueSet/bfarm/alpha-id
Alias: $diagnoses-sct = https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/ValueSet/diagnoses-sct

// MII Diagnose extensions
// Standard FHIR extensions for conditions
Alias: $condition-assertedDate = http://hl7.org/fhir/StructureDefinition/condition-assertedDate
Alias: $condition-ruledOut = http://hl7.org/fhir/StructureDefinition/condition-ruledOut
Alias: $MII_PR_Diagnose_Condition = https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/StructureDefinition/Diagnose

// FHIR observation related code systems
Alias: $observation-category = http://terminology.hl7.org/CodeSystem/observation-category

// ICU module aliases — entfernt 2026-09-13 mit der ICU-Abhaengigkeit.
// mii-pr-seltene-kopfumfang erbt jetzt direkt vom deutschen Basisprofil;
// die Begruendung steht im Kopf jenes Profils.

// ---- Template-Aliases (mii-kds-module-template v0.11.3, per-Definition-Merge; Modul-Definitionen gewinnen) ----
Alias: $sct = http://snomed.info/sct|http://snomed.info/sct/11000274103/version/20261115
Alias: $sct-no-ver = http://snomed.info/sct
Alias: $loinc = http://loinc.org
Alias: $icd-10 = http://hl7.org/fhir/sid/icd-10
Alias: $icd-o-3 = http://terminology.hl7.org/CodeSystem/icd-o-3
Alias: $alpha-id-vs = http://fhir.de/ValueSet/bfarm/alpha-id
Alias: $ops = http://fhir.de/CodeSystem/bfarm/ops
Alias: $orpha = http://www.orpha.net
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $v3-ObservationValue = http://terminology.hl7.org/CodeSystem/v3-ObservationValue
Alias: $v3-ActCode = http://terminology.hl7.org/CodeSystem/v3-ActCode
Alias: $v3-ActPriority = http://terminology.hl7.org/CodeSystem/v3-ActPriority
Alias: $identifier-type-de-basis = http://fhir.de/CodeSystem/identifier-type-de-basis
Alias: $gender-amtlich-de = http://fhir.de/CodeSystem/gender-amtlich-de
Alias: $ags = http://fhir.de/sid/destatis/ags
Alias: $data-absent-reason = http://hl7.org/fhir/StructureDefinition/data-absent-reason
Alias: $MII-Reference = https://www.medizininformatik-initiative.de/fhir/core/StructureDefinition/MII-Reference
Alias: $crmi-license = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-license
Alias: $crmi-license-detail = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-licenseDetail
Alias: $crmi-manifestlibrary = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-manifestlibrary
Alias: $crmi-manifestparameters = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-manifestparameters
Alias: $crmi-referenceSource = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-referenceSource
Alias: $crmi-softwaresystem = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-softwaresystem
Alias: $crmi-shareableimplementationguide = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareableimplementationguide
Alias: $crmi-publishableimplementationguide = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishableimplementationguide
Alias: $crmi-shareablestructuredefinition = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareablestructuredefinition
Alias: $crmi-publishablestructuredefinition = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishablestructuredefinition
Alias: $crmi-shareablevalueset = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareablevalueset
Alias: $crmi-computablevalueset = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-computablevalueset
Alias: $crmi-publishablevalueset = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishablevalueset
Alias: $crmi-expandedvalueset = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-expandedvalueset
Alias: $crmi-shareablecodesystem = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareablecodesystem
Alias: $crmi-publishablecodesystem = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishablecodesystem
Alias: $crmi-shareablecapabilitystatement = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareablecapabilitystatement
Alias: $crmi-publishablecapabilitystatement = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishablecapabilitystatement
Alias: $crmi-shareablesearchparameter = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareablesearchparameter
Alias: $crmi-publishablesearchparameter = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishablesearchparameter
Alias: $crmi-publishable-bundle = http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishable-bundle
Alias: $crmi-release-version-behavior-codes = http://hl7.org/fhir/uv/crmi/CodeSystem/crmi-release-version-behavior-codes
Alias: $crmi-release-experimental-behavior-codes = http://hl7.org/fhir/uv/crmi/CodeSystem/crmi-release-experimental-behavior-codes
Alias: $crmi-release-version-behavior = http://hl7.org/fhir/uv/crmi/ValueSet/crmi-release-version-behavior
Alias: $crmi-release-experimental-behavior = http://hl7.org/fhir/uv/crmi/ValueSet/crmi-release-experimental-behavior

// JARDIN-Datenpunkte (Issues #34-#38) — 2026-09-01
Alias: $icf = http://hl7.org/fhir/sid/icf
// Modul Studie: Register (Library) und Proband (ResearchSubject)
Alias: $mii-pr-studie-proband = https://www.medizininformatik-initiative.de/fhir/modul-studie/StructureDefinition/mii-pr-studie-proband
Alias: $mii-pr-studie-register = https://www.medizininformatik-initiative.de/fhir/modul-studie/StructureDefinition/mii-pr-studie-register
// BfArM ICF (Package bfarm.terminologien.icf 2005.0.0) — Beurteilungsmerkmale
Alias: $icf-q-ausmass = https://terminologien.bfarm.de/fhir/ValueSet/icf-q-ausmass-der-schaedigung
Alias: $icf-q-ausmass-s = https://terminologien.bfarm.de/fhir/ValueSet/icf-q-ausmass-der-schaedigung-s
Alias: $icf-q-art = https://terminologien.bfarm.de/fhir/ValueSet/icf-q-art-oder-veraenderung-in-der-entsprechenden-koerperstruktur
Alias: $icf-q-lokalisation = https://terminologien.bfarm.de/fhir/ValueSet/icf-q-anatomische-lokalisation
Alias: $icf-q-leistung = https://terminologien.bfarm.de/fhir/ValueSet/icf-q-leistungsfaehigkeit-und-leistung
Alias: $icf-q-barrieren = https://terminologien.bfarm.de/fhir/ValueSet/icf-q-barrieren
Alias: $icf-q-foerderfaktoren = https://terminologien.bfarm.de/fhir/ValueSet/icf-q-foerderfaktoren

// MII-Patient aus dem Base-Modul (Canonical unter modul-person, ausgeliefert im Paket base)
Alias: $mii-pr-person-patient = https://www.medizininformatik-initiative.de/fhir/core/modul-person/StructureDefinition/Patient
