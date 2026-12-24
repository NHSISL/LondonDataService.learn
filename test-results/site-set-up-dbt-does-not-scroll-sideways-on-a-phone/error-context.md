# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: site.spec.ts >> set-up/dbt/ does not scroll sideways on a phone
- Location: tests/browser/site.spec.ts:42:3

# Error details

```
Error: at 320 pixels wide

expect(received).toBe(expected) // Object.is equality

Expected: 0
Received: 596
```

# Page snapshot

```yaml
- generic [active] [ref=e1]:
  - link "Skip to content" [ref=e2] [cursor=pointer]:
    - /url: "#_top"
  - generic [ref=e3]:
    - banner [ref=e4]:
      - generic [ref=e5]:
        - link "Learn LDS data engineering" [ref=e7] [cursor=pointer]:
          - /url: /LondonDataService.learn/
        - button "Search" [ref=e11] [cursor=pointer]
    - navigation "Main":
      - button "Menu" [ref=e14] [cursor=pointer]
    - generic [ref=e19]:
      - complementary:
        - navigation [ref=e20]:
          - group [ref=e21]:
            - generic "On this page Overview" [ref=e22]:
              - generic [ref=e23] [cursor=pointer]: On this page
              - generic [ref=e26]: Overview
      - main [ref=e28]:
        - heading "dbt" [level=1] [ref=e31]
        - generic [ref=e33]:
          - generic [ref=e34]:
            - complementary "This page is not written yet" [ref=e35]:
              - paragraph [aria-hidden] [ref=e36]: This page is not written yet
              - paragraph [ref=e40]:
                - text: Follow its progress in
                - link "issue 12 on GitHub" [ref=e41] [cursor=pointer]:
                  - /url: https://github.com/NHSISL/LondonDataService.learn/issues/12
                - text: .
            - paragraph [ref=e42]: "It will cover:"
            - list [ref=e43]:
              - listitem [ref=e44]: what dbt is
              - listitem [ref=e45]: installing Python and dbt
            - generic [ref=e46]: Wide made-up block
          - generic [ref=e47]:
            - link "Edit page" [ref=e49] [cursor=pointer]:
              - /url: https://github.com/NHSISL/LondonDataService.learn/edit/main/src/content/docs/set-up/dbt.mdx
            - generic [ref=e52]:
              - link [ref=e53] [cursor=pointer]:
                - /url: /LondonDataService.learn/set-up/git-and-github/
                - generic [ref=e56]: PreviousGit and GitHub
              - link [ref=e57] [cursor=pointer]:
                - /url: /LondonDataService.learn/set-up/snowflake-access/
                - generic [ref=e60]: NextSnowflake access
```

# Test source

```ts
  1  | import { existsSync, readFileSync } from 'node:fs';
  2  | import AxeBuilder from '@axe-core/playwright';
  3  | import { expect, test } from '@playwright/test';
  4  | 
  5  | // The build's own list of pages, so a new page is checked without changing this file.
  6  | const sitemap = 'dist/sitemap-0.xml';
  7  | if (!existsSync(sitemap)) throw new Error('No built site found. Run `npm run build` first.');
  8  | const base = '/LondonDataService.learn/';
  9  | const pages = [...readFileSync(sitemap, 'utf8').matchAll(/<loc>([^<]+)<\/loc>/g)].map(
  10 |   (match) => new URL(match[1]!).pathname.slice(base.length) || './',
  11 | );
  12 | pages.push('404.html');
  13 | 
  14 | // Starlight's search button is named "Search" and shows "Search Ctrl K". The extra text is a shortcut
  15 | // hint, also given in aria-keyshortcuts, and saying "Search" to voice control works. Only this rule on
  16 | // this button is ignored.
  17 | const accepted = new Set(['label-content-name-mismatch: button[data-open-modal=""]']);
  18 | 
  19 | const wcag = ['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'wcag22aa'];
  20 | 
  21 | test('the list of pages is not empty', () => {
  22 |   expect(pages.length).toBeGreaterThan(10);
  23 | });
  24 | 
  25 | for (const path of pages) {
  26 |   for (const colorScheme of ['light', 'dark'] as const) {
  27 |     test(`${path} passes accessibility checks in ${colorScheme} mode`, async ({ browser }) => {
  28 |       const context = await browser.newContext({ colorScheme });
  29 |       const page = await context.newPage();
  30 |       await page.goto(path);
  31 |       await expect(page.locator('html')).toHaveAttribute('data-theme', colorScheme);
  32 |       const { violations } = await new AxeBuilder({ page }).withTags(wcag).analyze();
  33 |       const problems = violations
  34 |         .flatMap(({ id, nodes }) => nodes.map((node) => `${id}: ${node.target.join(' ')}`))
  35 |         .filter((problem) => !accepted.has(problem));
  36 |       expect(problems).toEqual([]);
  37 |       await context.close();
  38 |     });
  39 |   }
  40 | 
  41 |   // 320 pixels is the narrowest width WCAG 2.2 AA asks for; 390 is a common phone.
  42 |   test(`${path} does not scroll sideways on a phone`, async ({ page }) => {
  43 |     for (const width of [320, 390]) {
  44 |       await page.setViewportSize({ width, height: 800 });
  45 |       await page.goto(path);
  46 |       const overflow = await page.evaluate(
  47 |         () => document.documentElement.scrollWidth - document.documentElement.clientWidth,
  48 |       );
> 49 |       expect(overflow, `at ${width} pixels wide`).toBe(0);
     |                                                   ^ Error: at 320 pixels wide
  50 |     }
  51 |   });
  52 | }
  53 | 
  54 | test('search finds a page and opens it', async ({ page }) => {
  55 |   await page.goto('./');
  56 |   await page.getByRole('button', { name: 'Search' }).click();
  57 |   await page.getByRole('dialog').getByRole('textbox').fill('pseudonymisation');
  58 |   await page.getByRole('dialog').getByRole('link', { name: 'Identifiers and pseudonymisation' }).first().click();
  59 |   await expect(page.getByRole('heading', { level: 1 })).toHaveText('Identifiers and pseudonymisation');
  60 | });
  61 | 
  62 | test('a reader can switch to dark mode, and the choice is kept', async ({ page }) => {
  63 |   await page.emulateMedia({ colorScheme: 'light' });
  64 |   await page.goto('./');
  65 |   await page.getByRole('combobox', { name: 'Select theme' }).first().selectOption('dark');
  66 |   await expect(page.locator('html')).toHaveAttribute('data-theme', 'dark');
  67 |   await page.goto('reference/glossary/');
  68 |   await expect(page.locator('html')).toHaveAttribute('data-theme', 'dark');
  69 | });
  70 | 
```