# PAH c.1222C>T - MolGen Variante - MII IG Kerndatensatz-Modul Seltene Erkrankungen v2027.0.0-ballot

## Example Observation: PAH c.1222C>T - MolGen Variante

-------

**English**

-------

Profile: [MII PR MolGen Variante](https://medizininformatik-initiative.github.io/kerndatensatzmodul-GenetischeTests/2027.0.2/StructureDefinition-mii-pr-molgen-variante.html) version: 2027.0.2

**status**: Final

**category**: Laboratory, Genetics

**code**: Genetic variant assessment

**subject**: [Max Mustermann (official) Male, DoB: 1990-01-01 ( http://test-krankenhaus.de/fhir/sid/patienten#12345)](Patient-mii-exa-seltene-patient.md)

**effective**: 2024-08-25

**value**: Present

**note**: , 

> 

Klinische Bewertung der Variante: pathogen.


> 

Homozygote pathogene PAH-Variante. Klassische Phenylketonurie; diaetetische Therapie indiziert.


> **component****code**: Gene studied [ID]**value**: PAH

> **component****code**: Genomic source class [Type]**value**: Germline

> **component****code**: DNA change (c.HGVS)**value**: NM_000277.3:c.1222C>T

> **component****code**: Amino acid change (pHGVS)**value**: NP_000268.1:p.Arg408Trp

> **component****code**: Allelic state**value**: Homozygous



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-seltene-molgen-variant-pah-pku",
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
  "effectiveDateTime" : "2024-08-25",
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
    "text" : "Homozygote pathogene PAH-Variante. Klassische Phenylketonurie; diaetetische Therapie indiziert."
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
        "code" : "HGNC:8582",
        "display" : "PAH"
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
        "code" : "48004-6"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://varnomen.hgvs.org",
        "code" : "NM_000277.3:c.1222C>T"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "48005-3"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://varnomen.hgvs.org",
        "code" : "NP_000268.1:p.Arg408Trp"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "53034-5"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "LA6705-3",
        "display" : "Homozygous"
      }]
    }
  }]
}

```
