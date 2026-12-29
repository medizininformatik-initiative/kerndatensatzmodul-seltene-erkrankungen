Profile: MII_PR_Seltene_Studieneinschluss_Anfrage
// Seit 2027.0.0 abgeleitet vom Profil des Moduls Studie (dort seit dem Ballot
// 2027 definiert). Geerbt werden status/subject MS, intent = proposal, Kategorie und Code
// (SNOMED 110465008 / 702475000) sowie die supportingInfo-Slices Studie und
// Proband. Hier ergaenzt: statusReason, Prioritaet, Publikation.
Parent: https://www.medizininformatik-initiative.de/fhir/modul-studie/StructureDefinition/mii-pr-studie-studieneinschluss-anfrage
Id: mii-pr-seltene-studieneinschluss-anfrage
Title: "MII PR SE Studieneinschluss Anfrage"
Description: "Anfrage zum Studieneinschluss"
* insert PR_CS_VS_Version
* insert Publisher
* insert CRMIProfileMetadataInherited
* ^experimental = false
* ^status = #active

* status MS
* status ^short = "draft | active | on-hold | revoked | completed | entered-in-error | unknown"
* status ^definition = "Status des Studieneinschlusses"
* status ^comment = "
    draft: Nicht umgesetzt, 
    active: In Umsetzung, 
    completed: Abgeschlossen oder abgebrochen (Patient verstorben)"

* extension contains http://hl7.org/fhir/StructureDefinition/request-statusReason named statusReason 0..1 MS
* extension[statusReason].value[x] only CodeableConcept
* extension[statusReason].valueCodeableConcept.coding 1..1 MS
* extension[statusReason].valueCodeableConcept.coding ^short = "Grund für Ablehnung"
* extension[statusReason].valueCodeableConcept.coding ^definition = "Grund für Ablehnung des Studieneinschlusses (Tod, Studie geschlossen etc)"

// intent = proposal wird als Pattern vom Studie-Profil geerbt; ein zusaetzlicher
// fixed-Wert hier verletzt eld-8 (pattern und fixed schliessen sich aus).

* reasonReference 0..* MS
//* reasonReference only Reference(MII_PR_MTB_Diagnose_Primaertumor or Condition)

* extension contains
    MII_EX_Seltene_Empfehlung_Prioritaet named Prioritaet 0..1 MS and
    MII_EX_Seltene_Empfehlung_Publikation named Publikation 0..* MS