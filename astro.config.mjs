import { defineConfig, envField } from 'astro/config';
import starlight from '@astrojs/starlight';
import starlightLinksValidator from 'starlight-links-validator';

const repo = 'https://github.com/NHSISL/LondonDataService.learn';

export default defineConfig({
  site: 'https://nhsisl.github.io',
  // GitHub Pages serves the site under the repository name. Links between pages must include it.
  base: '/LondonDataService.learn',
  trailingSlash: 'always',
  env: {
    schema: {
      // The release tag being published. Only the publishing workflow sets it.
      SITE_RELEASE: envField.string({ context: 'server', access: 'public', optional: true }),
    },
  },
  integrations: [
    starlight({
      title: 'Learn LDS data engineering',
      description: 'Get started in London Data Service data engineering.',
      logo: { src: './src/assets/onelondon-logo.png', alt: 'OneLondon' },
      favicon: '/favicon.png',
      customCss: ['./src/styles/theme.css'],
      locales: { root: { label: 'English', lang: 'en-GB' } },
      social: [{ icon: 'github', label: 'GitHub', href: repo }],
      editLink: { baseUrl: `${repo}/edit/main/` },
      components: { Footer: './src/components/Footer.astro' },
      // Fails the build on a broken internal link.
      plugins: [starlightLinksValidator()],
      sidebar: [
        {
          label: 'Start here',
          items: ['start-here/what-lds-does', 'start-here/how-the-team-works', 'start-here/first-week'],
        },
        {
          label: 'Understand the platform',
          items: ['platform/journey-of-a-record', 'platform/what-is-olids', 'platform/building-next'],
        },
        {
          label: 'Understand the data',
          items: ['data/sources', 'data/what-a-row-means', 'data/identifiers'],
        },
        {
          label: 'Get set up',
          items: ['set-up/git-and-github', 'set-up/dbt', 'set-up/snowflake-access', 'set-up/local-development'],
        },
        { label: 'First contribution', items: ['first-contribution/walkthrough'] },
        {
          label: 'How we build',
          items: [
            'how-we-build/repository-map',
            'how-we-build/naming',
            'how-we-build/testing',
            'how-we-build/versioning',
            'how-we-build/review',
          ],
        },
        { label: 'Glossary and links', items: ['reference/glossary', 'reference/links'] },
      ],
    }),
  ],
});
