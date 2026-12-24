// Checks that a release is ready to publish: node scripts/check-release.mjs v1.2.0
import { spawnSync } from 'node:child_process';
import { readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

const releaseTag = /^v(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$/;

/** Reasons not to publish a release. Empty if it is ready. */
export function findReleaseProblems({ tag, changelog, isOnMain }) {
  if (!releaseTag.test(tag)) return [`"${tag}" is not a release tag such as v1.2.0`];

  const version = tag.slice(1);
  const problems = [];
  const hasEntry = changelog.split('\n').some((line) => line.startsWith(`## [${version}]`));
  if (!hasEntry) problems.push(`CHANGELOG.md has no entry for ${version}`);
  if (!isOnMain) problems.push(`${tag} is not on main`);
  return problems;
}

/** True if the tag's commit is part of the branch. */
export function isOnBranch(tag, branch, cwd = process.cwd()) {
  const { status, stderr } = spawnSync('git', ['merge-base', '--is-ancestor', `refs/tags/${tag}`, branch], {
    cwd,
    encoding: 'utf8',
  });
  // Git answers yes with 0 and no with 1. Anything else means it could not tell.
  if (status !== 0 && status !== 1) throw new Error(`Could not compare ${tag} with ${branch}: ${stderr}`);
  return status === 0;
}

if (import.meta.url === pathToFileURL(process.argv[1] ?? '').href) {
  const tag = process.argv[2] ?? '';
  const problems = findReleaseProblems({
    tag,
    changelog: readFileSync('CHANGELOG.md', 'utf8'),
    isOnMain: releaseTag.test(tag) && isOnBranch(tag, 'origin/main'),
  });
  problems.forEach((problem) => console.error(problem));
  if (problems.length) process.exit(1);
  console.log(`${tag} is ready to publish.`);
}
