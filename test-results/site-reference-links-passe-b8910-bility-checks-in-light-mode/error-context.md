# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: site.spec.ts >> reference/links/ passes accessibility checks in light mode
- Location: tests/browser/site.spec.ts:27:5

# Error details

```
Error: expect(received).toEqual(expected) // deep equality

- Expected  - 1
+ Received  + 3

- Array []
+ Array [
+   "color-contrast: p:nth-child(4)",
+ ]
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
        - button "Search" [ref=e11] [cursor=pointer]:
          - generic [aria-hidden] [ref=e14]: Search
          - generic [ref=e15]:
            - generic [ref=e16]: Ctrl
            - generic [ref=e17]: K
        - generic [ref=e18]:
          - link "GitHub" [ref=e20] [cursor=pointer]:
            - /url: https://github.com/NHSISL/LondonDataService.learn
          - generic [ref=e25]:
            - generic [ref=e26]: Select theme
            - combobox "Select theme" [ref=e27] [cursor=pointer]:
              - option "Dark"
              - option "Light"
              - option "Auto" [selected]
    - navigation "Main":
      - list [ref=e31]:
        - listitem [ref=e32]:
          - group [ref=e33]:
            - generic "Start here" [ref=e34] [cursor=pointer]
            - list [ref=e38]:
              - listitem [ref=e39]:
                - link "What LDS does" [ref=e40] [cursor=pointer]:
                  - /url: /LondonDataService.learn/start-here/what-lds-does/
              - listitem [ref=e41]:
                - link "How the team works" [ref=e42] [cursor=pointer]:
                  - /url: /LondonDataService.learn/start-here/how-the-team-works/
              - listitem [ref=e43]:
                - link "Your first week" [ref=e44] [cursor=pointer]:
                  - /url: /LondonDataService.learn/start-here/first-week/
        - listitem [ref=e45]:
          - group [ref=e46]:
            - generic "Understand the platform" [ref=e47] [cursor=pointer]
            - list [ref=e51]:
              - listitem [ref=e52]:
                - link "Journey of a record" [ref=e53] [cursor=pointer]:
                  - /url: /LondonDataService.learn/platform/journey-of-a-record/
              - listitem [ref=e54]:
                - link "What OLIDS is" [ref=e55] [cursor=pointer]:
                  - /url: /LondonDataService.learn/platform/what-is-olids/
              - listitem [ref=e56]:
                - link "What we are building next" [ref=e57] [cursor=pointer]:
                  - /url: /LondonDataService.learn/platform/building-next/
        - listitem [ref=e58]:
          - group [ref=e59]:
            - generic "Understand the data" [ref=e60] [cursor=pointer]
            - list [ref=e64]:
              - listitem [ref=e65]:
                - link "Where data comes from" [ref=e66] [cursor=pointer]:
                  - /url: /LondonDataService.learn/data/sources/
              - listitem [ref=e67]:
                - link "What a row means" [ref=e68] [cursor=pointer]:
                  - /url: /LondonDataService.learn/data/what-a-row-means/
              - listitem [ref=e69]:
                - link "Identifiers and pseudonymisation" [ref=e70] [cursor=pointer]:
                  - /url: /LondonDataService.learn/data/identifiers/
        - listitem [ref=e71]:
          - group [ref=e72]:
            - generic "Get set up" [ref=e73] [cursor=pointer]
            - list [ref=e77]:
              - listitem [ref=e78]:
                - link "Git and GitHub" [ref=e79] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/git-and-github/
              - listitem [ref=e80]:
                - link "dbt" [ref=e81] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/dbt/
              - listitem [ref=e82]:
                - link "Snowflake access" [ref=e83] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/snowflake-access/
              - listitem [ref=e84]:
                - link "Local development" [ref=e85] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/local-development/
        - listitem [ref=e86]:
          - group [ref=e87]:
            - generic "First contribution" [ref=e88] [cursor=pointer]
            - list [ref=e92]:
              - listitem [ref=e93]:
                - link "Your first pull request" [ref=e94] [cursor=pointer]:
                  - /url: /LondonDataService.learn/first-contribution/walkthrough/
        - listitem [ref=e95]:
          - group [ref=e96]:
            - generic "How we build" [ref=e97] [cursor=pointer]
            - list [ref=e101]:
              - listitem [ref=e102]:
                - link "Repository map" [ref=e103] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/repository-map/
              - listitem [ref=e104]:
                - link "Naming" [ref=e105] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/naming/
              - listitem [ref=e106]:
                - link "Testing" [ref=e107] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/testing/
              - listitem [ref=e108]:
                - link "Versioning" [ref=e109] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/versioning/
              - listitem [ref=e110]:
                - link "Review" [ref=e111] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/review/
        - listitem [ref=e112]:
          - group [ref=e113]:
            - generic "Glossary and links" [ref=e114] [cursor=pointer]
            - list [ref=e118]:
              - listitem [ref=e119]:
                - link "Glossary" [ref=e120] [cursor=pointer]:
                  - /url: /LondonDataService.learn/reference/glossary/
              - listitem [ref=e121]:
                - link "Links" [ref=e122] [cursor=pointer]:
                  - /url: /LondonDataService.learn/reference/links/
    - generic [ref=e124]:
      - complementary [ref=e125]:
        - navigation [ref=e130]:
          - heading "On this page" [level=2] [ref=e131]
          - list [ref=e132]:
            - listitem [ref=e133]:
              - link "Overview" [ref=e134] [cursor=pointer]:
                - /url: "#_top"
      - main [ref=e136]:
        - heading "Links" [level=1] [ref=e139]
        - generic [ref=e141]:
          - generic [ref=e142]:
            - complementary "This page is not written yet" [ref=e143]:
              - paragraph [aria-hidden] [ref=e144]: This page is not written yet
              - paragraph [ref=e148]:
                - text: Follow its progress in
                - link "issue 16 on GitHub" [ref=e149] [cursor=pointer]:
                  - /url: https://github.com/NHSISL/LondonDataService.learn/issues/16
                - text: .
            - paragraph [ref=e150]: "It will cover:"
            - list [ref=e151]:
              - listitem [ref=e152]: LDS documentation
              - listitem [ref=e153]: trusted places to learn SQL, Git, dbt and Snowflake
            - paragraph [ref=e154]: Pale made-up text
          - generic [ref=e155]:
            - link "Edit page" [ref=e157] [cursor=pointer]:
              - /url: https://github.com/NHSISL/LondonDataService.learn/edit/main/src/content/docs/reference/links.mdx
            - link [ref=e161] [cursor=pointer]:
              - /url: /LondonDataService.learn/reference/glossary/
              - generic [ref=e164]: PreviousGlossary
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
> 36 |       expect(problems).toEqual([]);
     |                        ^ Error: expect(received).toEqual(expected) // deep equality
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
  49 |       expect(overflow, `at ${width} pixels wide`).toBe(0);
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