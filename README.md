# Altrion — site audit + redesign concept

Live preview: https://altrion-redesign.vercel.app
Current site: https://altrion.ai
Finrez · December 2026

![OG preview](og/og-preview.gif)

## Concept

**Rack focus.** The current hero puts the words "Perfectly clear" over a blurred green haze. This concept makes the promise literal: the headline pulls into focus on load, and the first chapter takes seven scattered, out-of-focus accounts and pulls them into one sharp ledger and one number as you scroll ("No more logging into twelve portals," their own line). Everything after that is stated plainly: the real product, one concrete analysis example, the security specifics, and the price.

## Brand read and positioning

Altrion's voice is calm, exact and reassuring ("Your data is yours. Always."). Its differentiators are read-only access, crypto and stocks counted as one portfolio, ETF look-through, and one flat price. Peers (Monarch, Empower, Quicken Simplifi, Origin, Kubera) all lead with a headline beside a dashboard mockup on a pastel field.

> Where peers sell "manage your money," Altrion sells sight: the site should feel like something coming into focus (exact, quiet, deep green) and say first that it's every account in one read-only view for $15 a month.

Right for this brand: sharp edges, real product screens, one price said plainly, honest long answers. Wrong: blur and haze, unsourced percentages, anonymous quotes, wealth-manager gold.

## Composition

Three compositions were sketched in grayscale before building: (A) typographic monument + sticky story, (B) index-as-hero listing account types, (C) magazine cover over a full-bleed product shot. **A** was chosen because the brand's promise is a change of state (scattered → clear), which only a scroll-driven story can show; B undersold the analysis and C leaned on product screenshots the hero can't legibly carry on a phone.

- Hero: typographic monument, centered, Flora lens image as a full-bleed band beneath.
- Page structure: long single scroll in chapters; Aggregate is a pinned scroll story.
- Grid: centered 1240px measure with full-bleed breakouts (lens, filmstrip, glass pane).
- Section rhythm: monument → sticky story → horizontal filmstrip → oversized equation + ledger → full-bleed image + spec grid → price monument → index list → FAQ → closing lockup. No two-column copy/media splits.

## Audit summary (by business impact)

1. **Price is hidden.** $15/month (or $160/year), no tiers, 14 days free, is only in the FAQ. The homepage never says what it costs, which is the first thing a comparison shopper needs and Altrion's strongest argument against Monarch and Kubera.
2. **Claims contradict each other.** The homepage and Benefits page promise real estate, private equity, multi-entity/trust tracking, "100% asset class coverage", role-based access controls and "government procurement" readiness; the FAQ says alternative assets are coming soon and the audience is "anyone… you do not need to be wealthy." JSON-LD advertises equity-backed lending and iOS/Android apps that aren't live. The FAQ cites legal Version 6.0 (May 1, 2026); the Legal page is Version 7.1 (Aug 11, 2026).
3. **Unsourced stats and anonymous quotes.** "73% of financial decisions," "11+ accounts per household," "3× faster," "11+ hours saved monthly" and three quote-marked lines with no author. For a product whose pitch is accuracy, these undercut trust. Source them or cut them.
4. **The look contradicts the promise.** "Perfectly clear" sits on a blurred haze; scroll-reveal content (stats, the security section) stays near-invisible when reached by an anchor jump.
5. **Weak share previews.** Every page uses the logo PNG as og:image. Connect and FAQ reuse the homepage title and description; FAQ's og:url drops the trailing slash vs its canonical.
6. **Navigation.** "Who We Serve" and "Security" are JavaScript buttons, not links, so they don't work from inner pages, can't be crawled and can't be opened in a new tab. The footer differs across pages (Benefits/FAQ/Legal use a different footer and anchor targets).
7. **Accessibility.** Body copy in Outfit 300 at slate-400 (#94A3B8, ~2.6:1 on white), labels at 11px, no skip link.
8. **Brand hygiene.** The favicon is a generic orange cursor glyph, not the Altrion mark. The logo exists only as a soft-edged raster (no vector master). British spellings ("Analyse", "customising", "authorise") appear alongside American ones.
9. **CTA goes to login.** Every "Get the full picture" button points to dashboard.altrion.ai/login; a trial-specific signup URL (or `?signup=1`) would convert better and be measurable.

## What's in the redesign

- Hero headline in their own words, focus-pull entrance, price and trial terms in the first screen.
- Scroll story: seven sample accounts (clearly labeled illustrative) converge from blurred chaos into one ledger and total. Reduced motion shows the finished ledger.
- Filmstrip of Altrion's real product screenshots (hotlinked from altrion.ai/img) with rewritten captions.
- Analysis told through one concrete example from their FAQ (VOO + QQQ + NVDA overlap) plus a ledger of what surfaces.
- Security as specifics: read-only, no stored passwords (Plaid OAuth), MFA required, AES-256/TLS 1.3, never sold, disconnect anytime; SOC 2 stated as a target, not a certification.
- One-plan pricing with a monthly/annual switch.
- "Who it's for" as situations drawn from their FAQ, replacing the UHNW/government positioning.
- Grouped FAQ (8 questions) with matching FAQPage JSON-LD.
- Mobile: own header menu, swipeable filmstrip, bottom tab bar (Accounts / Security / Pricing / Trial) with scroll-spy.

## Imagery (Flora)

Project: altrion.ai redesign, Site redesigns folder — https://app.flora.ai/projects/ns75vq55cjpv9vym3ttw5a4kzn8kddnc
Model: Nano Banana Pro (t2i-gemini-3-pro), 2K. Eight generations over two rounds, $1.44 total. Round 2 pushed both images more abstract, toward the focus concept.

| Used for | Prompt summary |
|---|---|
| Hero band (round 2) | Blurred green light converging on one sharp two-tone glass ridge, echoing the mark's split arrowhead |
| Security band (round 2) | Fluted glass, frosted on the left, clear on the right |
| Alternates | Receding glass planes in a focus gradient (runner-up hero); round 1 lens and glass pane |
| Not used | Glass vault block, ring of glass shards on gray (off-brand background) |

Generated concept art: approve or replace before launch. `fetch-media.sh` runs as the Vercel build step and downloads both images (plus Altrion's six product screenshots) into `img/`, so the page serves them from its own domain. Before launch, commit the final files into `img/` and drop the build step.

## Pattern references (Mobbin, structure only)

- Reflect, single-plan pricing: one price set large, features in two columns.
- Monarch, pricing with trial: honest monthly vs yearly switch.
- Wise and Maze, security sections: dark field, named standards rather than icon cards.
- Origin, track hero: one number instead of a busy dashboard.
- Notion, connections list: a plain list of what connects.

## Notes before launch

- **Logo** is a vector rebuild traced from the raster on altrion.ai. Replace with the client's master vector; regenerate `favicon.svg` and the PNG icons.
- **Fonts:** headings are set in the stack `"F37 Lineca", Outfit`. Lineca is licensed; drop the client's `F37LinecaGreek-VF.woff2` into `/fonts` and uncomment the `@font-face` note in `<head>`. Previews show Outfit.
- **Product screenshots** are copied from altrion.ai/img at build time by `fetch-media.sh`.
- **Sample accounts** in the scroll story are illustrative and labeled as such.
- **Confirm:** trial signup URL (all CTAs currently go to /login), SOC 2 timeline wording, which features to name in pricing (Ask Altrion, Clearflow, Scenario Modeler are from the FAQ).
- No invented stats, prices, testimonials or awards.

## Spacing, type and performance

- Spacing tokens 8/12/16/24/32/48/64, section padding `clamp(64px,9vw,112px)`.
- Outfit only (400–700); body 17px/1.65 (16px on phones); no light weights.
- One rAF-throttled scroll handler drives the story and scroll-spy; reduced motion disables the pin and all entrance animation.
- axe-core (WCAG 2.2 AA + best practice): 0 violations at 1440 and 390.

## Files

- `index.html` — the page (self-contained CSS/JS)
- `logo.svg`, `favicon.svg`, `apple-touch-icon.png`, `icon-192.png`, `icon-512.png`, `site.webmanifest`
- `og/og-video.html` (deterministic `render(t)` composition), `og/og-video.mp4` (8s, 60fps), `og/og-image.jpg`, `og/og-preview.gif`

## Social preview & metadata

- Live URL: https://altrion-redesign.vercel.app — `og:url` and canonical point here until launch so Facebook/LinkedIn show this preview, not the old site's.
- At launch: find-and-replace `https://altrion-redesign.vercel.app` with `https://altrion.ai` across `index.html`.
- Check the preview in the Facebook Sharing Debugger after each deploy.
