// Module-specific (Seltene Erkrankungen), not part of the template sync.
//
// Examples that claim a profile of another MII module carry that module's
// version in meta.profile. FSH cannot read the dependency version from
// sushi-config.yaml, so the claim RuleSets in input/fsh/rulesets/version.fsh
// repeat it. This test fails when a RuleSet and the dependency disagree.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const sushiConfig = readFileSync(join(root, 'sushi-config.yaml'), 'utf8');
const versionFsh = readFileSync(join(root, 'input/fsh/rulesets/version.fsh'), 'utf8');

// RuleSet name -> { package id, canonical base of that module }
const CLAIMS = {
  MetaProfileMolGen: {
    packageId: 'de.medizininformatikinitiative.kerndatensatz.molgen',
    canonicalBase: 'https://www.medizininformatik-initiative.de/fhir/ext/modul-molgen/StructureDefinition/',
  },
};

function dependencyVersion(packageId) {
  const escaped = packageId.replaceAll('.', '\\.');
  const match = sushiConfig.match(new RegExp(`^\\s+${escaped}:\\s*["']?([^\\s"'#]+)`, 'm'));
  return match?.[1];
}

function claimedVersion(ruleSet, canonicalBase) {
  const start = versionFsh.indexOf(`RuleSet: ${ruleSet}(`);
  if (start < 0) return undefined;
  const next = versionFsh.indexOf('\nRuleSet:', start + 1);
  const body = versionFsh.slice(start, next < 0 ? undefined : next);
  const at = body.indexOf(canonicalBase);
  if (at < 0) return undefined;
  return body.slice(at).match(/\|([^"\s]+)"/)?.[1];
}

for (const [ruleSet, { packageId, canonicalBase }] of Object.entries(CLAIMS)) {
  test(`${ruleSet} claims the version of the ${packageId} dependency`, () => {
    const dependency = dependencyVersion(packageId);
    assert.ok(dependency, `${packageId} is not a dependency in sushi-config.yaml`);
    const claimed = claimedVersion(ruleSet, canonicalBase);
    assert.ok(claimed, `RuleSet ${ruleSet} with ${canonicalBase}…|<version> not found in version.fsh`);
    assert.equal(claimed, dependency, `${ruleSet} claims ${claimed}, sushi-config.yaml depends on ${dependency}`);
  });
}
