# ITRHD Design System (v1)

Source: `css/itrhd-ui.css` + `js/itrhd-ui.js`. Use for every new page.

## Page skeleton (.asp)
```
<!-- #include file="data.asp" -->            (only if page uses DB or footer counter)
<!DOCTYPE html> ... <link rel="stylesheet" href="css/itrhd-ui.css"> ...
<body>
<!-- #include file="ui-header.asp" -->
<main id="main"> ...sections... </main>
<!-- #include file="ui-footer.asp" -->       (loads js/itrhd-ui.js)
</body>
```
Do NOT load bootstrap.css / style.css on migrated pages. They clash with the resets.

## Tokens
| Token | Value | Use |
|---|---|---|
| --ink / --ink-2 | #101823 / #16243a | headings, footer bg |
| --body / --muted | #3d4552 / #68707c | text / labels |
| --primary / -600 / -100 | #0b3d68 / #082a49 / #e6ecf3 | buttons, links, tints |
| --accent | #9a2b2b | eyebrows, News & Events |
| --gold | #b5872a | tags, hero accents |
| --sand / --paper / --line | #f4f5f7 / #fff / #d8dce2 | bands / cards / borders |
| --radius / -sm | 4px / 3px | all corners |
| --shadow-sm / -md | | cards, modal |
| --max | 1200px | `.wrap` width |
| --font-serif | Source Serif 4 | h1-h4, titles |
| --font-sans | Public Sans | body, UI |

## Components
| Class | Use | Notes |
|---|---|---|
| `.btn` + `--primary` `--ghost` `--glass` `--lg` | actions | glass = on dark/photo only |
| `.link` + arrow svg | inline CTA | |
| `.eyebrow` | small red label above titles | |
| `.section` `.section__head` `.section__title` `.section__lead` | standard band | `.events`, `.split` = tinted bands |
| `.cards` > `.card` `.card--media` | 3-col grid, image + title + text + links | add `.reveal` for scroll-in |
| `.alert` | top event bar | tag + text + link |
| `.hero` | home only | 3 slides via `.hero__slide` |
| `.split` + `.member-card` | text + dark CTA card | |
| `.poster` | clickable event poster, opens modal | NEW |
| `.facts` (dl) | label/value rows (venue, dates) | NEW |
| `.modal` | dialog | NEW, see below |
| `.nav__link--news` | pulsing "News & Events" link | |
| `.drop`, `.drop--wide`, `.drop__label` | nav dropdowns | |

## Inner-page pattern (used by events.asp)
```
<!-- #include file="data.asp" -->          (always first: ui-header is static and does not open the DB)
...head...
<body>
<!-- #include file="ui-header.asp" -->
<header class="page-head"><div class="wrap">
  <nav class="crumbs" aria-label="Breadcrumb"><a href="index.asp">Home</a><span aria-current="page">Page</span></nav>
  <h1 class="page-title">Page</h1>
</div></header>
<main id="main" class="page-body"><div class="wrap"> ...content... </div></main>
<!-- #include file="ui-footer.asp" -->
```
| Class | Use |
|---|---|
| `.page-head` `.crumbs` `.page-title` | title band + breadcrumb on every inner page |
| `.page-body` | main content padding |
| `[data-tabs]` `.tabs__list` `.tabs__tab` `.tabs__panel` | tabs (role=tablist/tab/tabpanel). Arrow keys, Home/End, `#panel-id` deep links. No JS = all panels visible |
| `.event` `.event__title` `.event__body` `.empty` | item whose HTML comes from the database. Body keeps raw HTML; images/tables are constrained |

## Modal
- Markup: `<div class="modal" id="x" role="dialog" aria-modal="true" aria-label="..." hidden> <div class="modal__dialog"> <button data-modal-close>&times;</button> ... </div></div>`
- Open: any `[data-modal-open="x"]`. Close: `[data-modal-close]`, Esc, backdrop click.
- `data-autoshow` on modal = opens on every page load (as the original site did).
- A11y: focus moves to close button, returns to trigger, Tab is held inside, body scroll locked.
- Do: use for one image or short message. Don't: forms or long content.

## Rules
0. Keep new .asp, .css, .js files ASCII-only (use `&mdash;`, `&amp;`, `&copy;`). IIS can garble UTF-8 files without a BOM.
1. Colors/spacing from tokens only. No new hex values.
2. Titles serif, UI text sans.
3. One `<h1>` per page. Cards use `<h3>`.
4. Images need alt; below-fold images `loading="lazy"`.
5. Motion respects `prefers-reduced-motion` (already global).

## Open items
- Hero photos are 960px wide (soft on large screens).
- Projects dropdown is static. Update `ui-header.asp` when projects change.

## Article
`.article` > `.article__aside` (pull statement) + `.article__body` (long text). Used by why.asp.
`.carousel` > `img` + `.carousel__btn`: image slider (why.asp).
