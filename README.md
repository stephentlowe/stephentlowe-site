# My Website: stephentlowe.com

Everything about my website, in one place.
Set up on 28 November 2026.

Website address: https://stephentlowe.com

---

## 1. The short version

- My website files are in this folder: **Sites > stephentlowe** (in my home folder).
- To change the website, I edit the files in this folder.
- To put my changes online, I run one command (see section 4).
- The website is hosted for free by **GitHub**.
- The domain name (stephentlowe.com) is rented from **GoDaddy**.

---

## 2. Where everything is

### On my Mac (this folder)

| File or folder | What it is |
|---|---|
| `README.md` | This guide. |
| `index.html` | The **Home** page: photo, bio, experience, education, research interests. |
| `awards.html` | The **Awards** page. |
| `publications.html` | The **Publications** page. |
| `books.html` | The **Books** page, with links to Amazon. |
| `style.css` | The look of the site: colours, fonts, spacing. White background, Inter font. |
| `favicon.svg` | The little "S" icon shown in the browser tab. |
| `assets` | Pictures used on the site (`stephen-lowe.jpg` is my photo). |
| `assets/fonts` | The Inter font (free, open licence). Similar to Cargo's Diatype font, which can only be used on Cargo sites. |
| `robots.txt`, `sitemap.xml` | Help Google find my pages. Rarely need changing. |
| `tools/deploy.sh` | The publish command (section 4). |
| `.deploy` (hidden) | A temporary copy made while publishing. Safe to ignore. |

To open this folder: in **Finder**, click **Go** in the menu bar, then **Home**, then open **Sites**, then **stephentlowe**.

### Online

| What | Where | Login |
|---|---|---|
| My website | https://stephentlowe.com | (public) |
| Hosting (website files online) | https://github.com/stephentlowe/stephentlowe-site | GitHub account **stephentlowe** |
| Hosting settings | https://github.com/stephentlowe/stephentlowe-site/settings/pages | GitHub |
| Domain verification | https://github.com/settings/pages | GitHub |
| Domain name and DNS | https://dcc.godaddy.com/control/portfolio/stephentlowe.com/settings?tab=dns | GoDaddy account |

---

## 3. How to change my website

1. Open this folder in Finder (see above).
2. Right-click `index.html` (Home), `awards.html` or `publications.html`, choose **Open With**, then **TextEdit**.
   Tip: in TextEdit, go to **Settings > Open and Save** and tick
   **"Display HTML files as HTML code instead of formatted text"**, or the file will look strange.
3. Change the words between the tags. For example, in
   `<p>This site is just getting started.</p>`
   change only the words, not the `<p>` and `</p>` parts.
4. Save (Command + S).
5. To preview before publishing, double-click the file. It opens in your web browser.

Easiest option: open Claude Code and ask, for example,
"Add a new publication to my Publications page: ..." and then "Publish it."

---

## 4. How to publish (put changes online)

1. Open the **Terminal** app.
2. Type this and press Return (change the words in quotes to describe your change):

   ```
   cd ~/Sites/stephentlowe && tools/deploy.sh "updated publications"
   ```

3. Wait. It takes about 30 seconds to a few minutes.
4. When it prints **LIVE**, the change is on the website.

If you don't see the change in your browser, press **Command + Shift + R** to refresh.

---

## 5. Everything we did to set this up (28 Nov 2026)

**Step 1: Tools.**
Installed the GitHub tool (`gh`) with Homebrew. Git was already installed.
Logged in to GitHub as **stephentlowe**.
Set the name on saved changes to "stephentlowe", using GitHub's private email
address (362373805+stephentlowe@users.noreply.github.com), so my real email is never shown publicly.

**Step 2: Website folder.**
Created this folder with a Home page, an About page, a style file, an icon,
robots.txt and sitemap.xml. Plain HTML and CSS. It works on phones and computers,
and switches to dark colours when the device is in dark mode.

**Step 3: GitHub repository.**
Created a public repository called **stephentlowe-site** on GitHub. It stores a
copy of this folder (branch "main") and the published website (branch "gh-pages").
It has to be public for free hosting. It contains only the website files, nothing private.

**Step 4: Publish command.**
Wrote `tools/deploy.sh`. When run, it:
- saves my changes and uploads them to GitHub
- copies only the public website files (never notes, drafts or tools)
- makes addresses clean (`stephentlowe.com/awards` instead of `awards.html`)
- adds a version number so visitors always get the newest version
- uploads the website and waits until it is live, then prints LIVE

**Step 5: GitHub Pages turned on.**
Hosting is served from the "gh-pages" branch, with the custom domain stephentlowe.com.
Added stephentlowe.com to my GitHub account's verified domains (with a TXT record at GoDaddy).

**Step 6: GoDaddy pointed at GitHub.**
In GoDaddy's DNS settings:
- Deleted the "Parked" record (GoDaddy's placeholder page).
- Added four "A" records sending stephentlowe.com to GitHub.
- Changed "www" to point to GitHub.
- Added a TXT record proving to GitHub that I own the domain.
- Did not touch the NS, SOA, _dmarc or _domainconnect records.
  (There is no email set up on this domain, so email was not affected.)

**Step 7: Secure connection (HTTPS).**
GitHub issued a free security certificate (from Let's Encrypt). It renews itself
automatically. Turned on "Enforce HTTPS" so every visitor gets the secure version.

**Step 8: Tested.**
All of these end up at https://stephentlowe.com with a valid certificate:
http://stephentlowe.com, https://www.stephentlowe.com and http://www.stephentlowe.com.
Each page works at a clean address, for example https://stephentlowe.com/awards.
Checked on a phone-sized screen and a laptop-sized screen.

**Step 9: Notes.**
Wrote this guide.

**Step 10: Moved my old JPL profile onto the site (28 Nov 2026).**
Copied my photo, bio, experience, education, research interests, awards and
publications from my old JPL researcher page. Left out the NASA and JPL logos and
JPL's website menus. Pages are now Home, Awards and Publications.

**Step 11: Simpler design (28 Nov 2026).**
White background, Inter font throughout, no lines or boxes. Removed dates from
Experience, Education and Research Interests. Added "Muon Space, Distinguished Scientist" at the top of
Experience. The bio now starts with my work at Muon Space.

---

## 6. My GoDaddy DNS records (do not delete)

These connect my domain to my website. If any are deleted, the website stops working.

| Type | Name | Value |
|---|---|---|
| A | @ | 185.199.108.153 |
| A | @ | 185.199.109.153 |
| A | @ | 185.199.110.153 |
| A | @ | 185.199.111.153 |
| CNAME | www | stephentlowe.github.io |
| TXT | _github-pages-challenge-stephentlowe | e4bbf503246e7388acec0b8b4ebad1 |

Also leave GoDaddy's own records alone: **NS**, **SOA**, **_dmarc**, **_domainconnect**.
Keep **Domain Forwarding OFF**, and do not connect GoDaddy's Website Builder.

---

## 7. If something goes wrong

**My change isn't showing.**
Press Command + Shift + R in the browser. Wait a minute and try again.

**The publish command says "Not live yet after 5 minutes".**
Go to https://github.com/stephentlowe/stephentlowe-site/actions.
A red X means something failed. Click it to read why, or ask Claude Code for help.

**The publish command says I'm not logged in.**
In Terminal, type `gh auth login` and follow the steps.
(Choose GitHub.com, HTTPS, Yes, and "Login with a web browser".)

**The website is completely gone, or shows a GoDaddy page.**
Check the GoDaddy DNS records against the table in section 6.

**The browser warns the site is "not secure".**
Go to https://github.com/stephentlowe/stephentlowe-site/settings/pages.
Remove the custom domain, click Save, type stephentlowe.com back in, and click Save.
Wait 5 to 30 minutes, then tick **Enforce HTTPS**.

**Anything else:** open Claude Code in this folder and say:
"Read README.md and help me fix my website."

---

## 8. Things saved outside this folder (normal, leave them)

A few things have to live in standard places on the Mac. They are listed here so you know they exist.

| What | Where | Why it's there |
|---|---|---|
| GitHub login | Mac **Keychain** (passwords) | Kept secure by macOS. |
| Git name and email | `~/.gitconfig` (hidden, in home folder) | Git reads it from there. |
| "Call me Steve" setting for Claude | `~/.claude/CLAUDE.md` | Claude Code reads it in every session. |
| Claude's memory notes | `~/.claude/projects/-Users-steve/memory/` | Claude Code reads it from there. |
| GitHub Command tool (`gh`) | `/opt/homebrew/bin/gh` | Installed by Homebrew. |
