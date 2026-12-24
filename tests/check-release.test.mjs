import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { test } from 'node:test';
import { findReleaseProblems, isOnBranch } from '../scripts/check-release.mjs';

const changelog = '# Changelog\n\n## [Unreleased]\n\n## [1.2.0] - 2026-01-31\n\n- A made-up change.\n';
const release = { tag: 'v1.2.0', changelog, isOnMain: true };

test('accepts a release that is on main and in the changelog', () => {
  assert.deepEqual(findReleaseProblems(release), []);
});

test('rejects a tag that is not vX.Y.Z, including a test release', () => {
  for (const tag of ['1.2.0', 'v1.2', 'v01.2.0', 'v1.2.0-beta.1', 'main', '']) {
    assert.equal(findReleaseProblems({ ...release, tag }).length, 1, tag);
  }
});

test('rejects a tag that has no changelog entry', () => {
  const problems = findReleaseProblems({ ...release, tag: 'v1.2.1' });
  assert.deepEqual(problems, ['CHANGELOG.md has no entry for 1.2.1']);
});

test('does not mistake a similar version for a changelog entry', () => {
  const similar = changelog.replace('1.2.0', '1x2.0');
  assert.equal(findReleaseProblems({ ...release, changelog: similar }).length, 1);
});

test('rejects a tag that is not on main', () => {
  assert.deepEqual(findReleaseProblems({ ...release, isOnMain: false }), ['v1.2.0 is not on main']);
});

test('tells whether a tag is on a branch', (t) => {
  const repo = mkdtempSync(join(tmpdir(), 'release-test-'));
  t.after(() => rmSync(repo, { recursive: true }));
  const git = (...args) => execFileSync('git', args, { cwd: repo, stdio: 'ignore' });
  const commit = (message) =>
    git('-c', 'user.name=Test', '-c', 'user.email=test@example.com', '-c', 'commit.gpgsign=false', 'commit', '--allow-empty', '-m', message);

  git('init', '--initial-branch=main');
  commit('On main');
  git('-c', 'tag.gpgsign=false', 'tag', 'v1.0.0');
  git('checkout', '-b', 'other');
  commit('Not on main');
  git('-c', 'tag.gpgsign=false', 'tag', 'v1.1.0');

  assert.equal(isOnBranch('v1.0.0', 'main', repo), true);
  assert.equal(isOnBranch('v1.1.0', 'main', repo), false);
});
