# BIGNxt website

**Built site:** `dist/` (upload this folder to any static host)
**Source:** everything else in this repo. Pure HTML/CSS/JS output, no framework, no server code.

## Rebuild after editing content

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File build.ps1   # regenerates ..\BIGNxt-website
powershell -NoProfile -ExecutionPolicy Bypass -File check.ps1   # QA: broken links, H1, titles, JSON-LD
powershell -NoProfile -ExecutionPolicy Bypass -File serve.ps1   # preview at http://localhost:8080
```

| To change | Edit |
|---|---|
| Programmes, universities, FAQs, scholarships, offices, articles | `data\data.ps1` |
| Design (colours, type, spacing) | `assets\css\styles.css` (tokens at the top) |
| Layout of a page type | `build.ps1` |
| Form endpoint, GA4, Meta Pixel ids | `assets\js\config.js` (edit in the built site too, no rebuild needed) |
| Legal text | `data\legal\*.txt` |

## What was built (36 pages)

Home, Programmes (filterable) + 15 programme pages, Universities + 5 university pages, Scholarships, Success stories, Insights + 3 articles, About, Contact, Apply, Privacy, Terms, Refund, 404. Plus `sitemap.xml`, `robots.txt`, and `_redirects` / `.htaccess` (301 map from the old WordPress URLs).

**Pages deliberately not rebuilt:** Career Services, Partner With Us (old URL redirects to Contact), Disclaimer and Intellectual Property Rights (both redirect to Terms).

## Going live

- Forms: set `formEndpoint` in `assets\js\config.js` (Zapier, Make, your CRM webhook or Formspree; the form POSTs JSON including UTM and click-id fields). Until then each submit opens WhatsApp with the enquiry pre-filled, so no lead is lost.
- Analytics: add `ga4` and `metaPixel` ids. They load only after a visitor accepts the cookie banner.
- Hosting: any static host. Netlify and Cloudflare Pages read `_redirects`; Apache reads `.htaccess`. Keep trailing slashes.
- After cut-over: submit `https://bignxt.com/sitemap.xml` in Search Console and spot-check the old programme URLs redirect.
- Fonts load from Google Fonts. Self-host them if you want zero third-party requests.
