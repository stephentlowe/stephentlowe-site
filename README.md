# stephentlowe.com

Personal website of Stephen T. Lowe. Plain HTML and CSS, no frameworks, no build step.

## Where things live

| What | Where |
|---|---|
| Site files (source) | `~/Sites/stephentlowe` on this Mac, branch `main` |
| Hosting | GitHub Pages, repository [stephentlowe/stephentlowe-site](https://github.com/stephentlowe/stephentlowe-site), served from the `gh-pages` branch (root folder) |
| Domain registrar and DNS | GoDaddy: My Products, stephentlowe.com, DNS |
| Pages settings | https://github.com/stephentlowe/stephentlowe-site/settings/pages |
| Domain verification | GitHub account Settings, Pages, Verified domains (TXT record `_github-pages-challenge-stephentlowe` at GoDaddy) |

DNS records at GoDaddy (do not remove these):

- `A @` to 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153 (GitHub Pages)
- `AAAA @` to 2606:50c0:8000::153, 2606:50c0:8001::153, 2606:50c0:8002::153, 2606:50c0:8003::153
- `CNAME www` to `stephentlowe.github.io`
- `TXT _github-pages-challenge-stephentlowe` (GitHub domain verification)

Domain Forwarding at GoDaddy must stay OFF.

## Files

- `index.html`, `about.html`: the pages. Add a page by copying one and adding it to the `<nav>` in every page and to `sitemap.xml`.
- `style.css`: all styling.
- `favicon.svg`, `robots.txt`, `sitemap.xml`: published as-is.
- `assets/`: pictures and other files for the site. Everything in it is published.
- `tools/deploy.sh`: publishes the site.
- Anything else (notes, drafts) is never published.

## Preview locally

Double-click `index.html`, or for a closer match to the live site:

```
cd ~/Sites/stephentlowe
python3 -m http.server 8000
```

then open http://localhost:8000. Press Ctrl+C to stop.

## Publish

```
cd ~/Sites/stephentlowe
tools/deploy.sh "what changed"
```

This saves your changes to git, pushes them to `main`, builds a clean copy in `.deploy/`
(clean URLs like `/about`, version stamps so browsers fetch fresh files, `version.txt`,
`CNAME`, `.nojekyll`), force-pushes that copy to `gh-pages`, and waits until
https://stephentlowe.com serves the new version. It prints `LIVE` when done.

`tools/deploy.sh --build-only` builds `.deploy/` without publishing, so you can inspect it.

## If the site doesn't update

1. Check the build at https://github.com/stephentlowe/stephentlowe-site/actions. A red X means the build failed. Click it to see why.
2. Hard-refresh the browser (Cmd+Shift+R).
3. Check that `curl https://stephentlowe.com/version.txt` matches the stamp the deploy printed.
4. Check DNS: `dig +short stephentlowe.com` should list the four 185.199.x.153 addresses.
5. If HTTPS shows a certificate error, go to the Pages settings, remove the custom domain, save, add `stephentlowe.com` back, wait for the certificate, then tick Enforce HTTPS.
6. If `gh` says you're not logged in, run `gh auth login`.
