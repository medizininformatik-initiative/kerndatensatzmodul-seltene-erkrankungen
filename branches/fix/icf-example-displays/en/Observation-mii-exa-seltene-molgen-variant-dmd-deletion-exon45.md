# DMD Exon 45 Deletion - MolGen Variante - MII IG Kerndatensatz-Modul Seltene Erkrankungen v2027.0.0-ballot

## Example Observation: DMD Exon 45 Deletion - MolGen Variante

-------

**English**

-------

Profile: [MII PR MolGen Variante](https://medizininformatik-initiative.github.io/kerndatensatzmodul-GenetischeTests/2027.0.2/StructureDefinition-mii-pr-molgen-variante.html) version: 2027.0.2

**status**: Final

**category**: Laboratory, Genetics

**code**: Genetic variant assessment

**subject**: [Max Mustermann (official) Male, DoB: 1990-01-01 ( http://test-krankenhaus.de/fhir/sid/patienten#12345)](Patient-mii-exa-seltene-patient.md)

**effective**: 2024-09-15

**value**: Present

**note**: , 

> 

Klinische Bewertung der Variante: pathogen.


> 

Deletion des Exons 45 (176 Basen, nicht durch drei teilbar). Das Leseraster verschiebt sich, es entsteht ein vorzeitiges Stopcodon und kein funktionsfaehiges Dystrophin. Duchenne-Muskeldystrophie.


> **component****code**: Gene studied [ID]**value**: DMD

> **component****code**: Genomic source class [Type]**value**: Germline

> **component****code**: DNA region name [Identifier]**value**: Exon 45



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-seltene-molgen-variant-dmd-deletion-exon45",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/variante|2027.0.2"]
  },
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "laboratory"
    }]
  },
  {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v2-0074",
      "code" : "GE"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "69548-6",
      "display" : "Genetic variant assessment"
    }]
  },
  "subject" : {
    "reference" : "Patient/mii-exa-seltene-patient"
  },
  "effectiveDateTime" : "2024-09-15",
  "valueCodeableConcept" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "LA9633-4",
      "display" : "Present"
    }]
  },
  "note" : [{
    "text" : "Klinische Bewertung der Variante: pathogen."
  },
  {
    "text" : "Deletion des Exons 45 (176 Basen, nicht durch drei teilbar). Das Leseraster verschiebt sich, es entsteht ein vorzeitiges Stopcodon und kein funktionsfaehiges Dystrophin. Duchenne-Muskeldystrophie."
  }],
  "component" : [{
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "48018-6"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://www.genenames.org/geneId",
        "code" : "HGNC:2928",
        "display" : "DMD"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "48002-0"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "LA6683-2",
        "display" : "Germline"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "47999-8"
      }]
    },
    "valueString" : "Exon 45"
  }]
}

```
