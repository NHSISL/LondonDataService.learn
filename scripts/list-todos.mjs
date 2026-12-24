// Lists every <Todo question="..." /> on the site.
import { globSync, readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

/** Questions in a page's source, as { line, question }. */
export function findTodos(text) {
  return [...text.matchAll(/<Todo\s+question=(?:"([^"]*)"|'([^']*)')/g)].map((match) => ({
    line: text.slice(0, match.index).split('\n').length,
    question: match[1] ?? match[2],
  }));
}

if (import.meta.url === pathToFileURL(process.argv[1] ?? '').href) {
  let count = 0;
  for (const file of globSync('src/content/docs/**/*.{md,mdx}').sort()) {
    for (const { line, question } of findTodos(readFileSync(file, 'utf8'))) {
      console.log(`${file}:${line} ${question}`);
      count += 1;
    }
  }
  console.log(`\n${count} open TODO${count === 1 ? '' : 's'}`);
}
