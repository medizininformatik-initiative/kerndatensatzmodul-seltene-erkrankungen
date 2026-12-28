// switch version of all conformance resources here
//
// MUSS mit sushi-config.yaml:version uebereinstimmen. Am 2026-09-03 stand
// hier noch 2027.0.0-ballot.rc1 (der bereits publizierte Stand), waehrend die Konfig
// bereits 2027.0.0-ballot.rc1 fuehrte — 56 Ressourcen trugen dadurch die
// Version des Vorgaengerreleases, neun gar keine. Der Simplifier-QC meldet
// das als "version not filled (correctly)".
RuleSet: Version
* version = "2027.0.0-ballot"

RuleSet: PR_CS_VS_Version
* ^version = "2027.0.0-ballot"
* insert PR_CS_VS_Date

// Datum aller Konformitaetsressourcen. Die CRMI-Publishable-Profile verlangen
// date (1..1). MUSS mit sushi-config.yaml:date uebereinstimmen und wird beim
// Release zusammen mit der Version oben umgestellt.
RuleSet: PR_CS_VS_Date
* ^date = "2026-09-14"

RuleSet: MetaProfile(canonical)
* meta.profile[+] = "{canonical}|2027.0.0-ballot"

// Profil-Claim fuer Beispiele, die ein Profil des Moduls Molekulargenetik
// beanspruchen (z. B. variante). Die Version MUSS der molgen-Abhaengigkeit in
// sushi-config.yaml entsprechen; scripts/dependency-claims.test.mjs prueft das.
RuleSet: MetaProfileMolGen(name)
* meta.profile[+] = "https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/{name}|2027.0.2"
