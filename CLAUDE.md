# Website Development Guidelines

## Bilingual (i18n) Rule

This website is bilingual: Chinese (zh) and English (en), defaulting to Chinese.

**When modifying any user-facing text, always update both Chinese and English versions simultaneously.**

Text is managed via Alpine.js:
- Inline: `x-text="$store.app.t('中文', 'English')"`
- Block content with mixed HTML: use paired `x-show="$store.app.lang==='zh'"` / `x-show="$store.app.lang==='en'" x-cloak`
- The `partials/` directory also contains bilingual text — update both languages there too.

## Tech Stack

| Tech | Version | Usage |
|------|---------|-------|
| Tailwind CSS | 4.0.x | Styling via `@theme` custom colors + utility classes |
| Alpine.js | 3.15.x | Language switching (`Alpine.store('app')`), scroll animations (`x-intersect`), reactivity |
| Preline UI | 3.2.x | Navbar `hs-collapse`, FAQ `hs-accordion` |
| htmx | 2.0.x | Dynamic partial loading (`hx-get` for specs panel) |

All dependencies are loaded via CDN — no build step required.

## Dev Server

```bash
bash dev.sh
```

Serves on port 3000. Auto-kills any process occupying the port.

## Key Architecture Notes

- `<body x-data>` provides the root Alpine scope — all directives rely on this.
- `Alpine.store('app')` holds global state: `lang` and helper `t(zh, en)`.
- Scroll-in animations use per-section `x-data="{ show: false }" x-intersect.once="show = true"`.
- Preline JS is re-initialized after Alpine hydration via `alpine:initialized` event.
- Custom theme colors (`claw`, `neon`, `hot`, `surface-*`) are defined in `<style type="text/tailwindcss">` `@theme` block.
