# BIGNxt static site generator (PowerShell 5.1, no dependencies).
# Usage:  powershell -NoProfile -ExecutionPolicy Bypass -File build.ps1
# Reads data\data.ps1 + assets\, writes the finished site to ..\BIGNxt-website\
# NOTE: keep this file ASCII-only. Non-ASCII content lives in data\data.ps1 (UTF-8).

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Out  = Join-Path (Split-Path -Parent $Root) "BIGNxt-website"
$utf8 = New-Object System.Text.UTF8Encoding($false)

. ([scriptblock]::Create([System.IO.File]::ReadAllText((Join-Path $Root "data\data.ps1"), $utf8)))

if (Test-Path $Out) { Remove-Item $Out -Recurse -Force }
New-Item -ItemType Directory -Path $Out | Out-Null
Copy-Item (Join-Path $Root "assets") (Join-Path $Out "assets") -Recurse

# ------------------------------------------------------------------ helpers
function Esc($s) { if ($null -eq $s) { return "" }; return [System.Net.WebUtility]::HtmlEncode([string]$s) }
function Save($rel, $content) {
  $p = Join-Path $Out $rel
  $d = Split-Path -Parent $p
  if (-not (Test-Path $d)) { New-Item -ItemType Directory -Path $d | Out-Null }
  [System.IO.File]::WriteAllText($p, $content, $utf8)
}
function Json($o) { return ($o | ConvertTo-Json -Depth 12 -Compress) }
$script:Sitemap = New-Object System.Collections.ArrayList
$Today = "2026-12-03"

# logo intrinsic sizes (prevents layout shift)
$LogoDim = @{}
Add-Type -AssemblyName System.Drawing
foreach ($u in $Unis.Values) {
  $f = Join-Path $Root ("assets\img\logos\" + $u.logo)
  if ($u.logo -like "*.svg") {
    $t = [System.IO.File]::ReadAllText($f)
    if ($t -match 'viewBox="[\d\.\-]+\s+[\d\.\-]+\s+([\d\.]+)\s+([\d\.]+)"') { $LogoDim[$u.key] = @([math]::Round([double]$Matches[1]), [math]::Round([double]$Matches[2])) } else { $LogoDim[$u.key] = @(300,100) }
  } else {
    $img = [System.Drawing.Image]::FromFile($f); $LogoDim[$u.key] = @($img.Width, $img.Height); $img.Dispose()
  }
}
function Logo($key, $cls = "", $eager = $false) {
  $u = $Unis[$key]; $d = $LogoDim[$key]
  $l = if ($eager) { "eager" } else { "lazy" }
  $c = if ($cls) { " class=`"$cls`"" } else { "" }
  return "<img$c src=`"/assets/img/logos/$($u.logo)`" alt=`"$(Esc $u.name) logo`" width=`"$($d[0])`" height=`"$($d[1])`" loading=`"$l`" decoding=`"async`">"
}

$Icons = @{
  clock  = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>'
  globe  = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3.2 3 14.8 0 18M12 3c-3 3.2-3 14.8 0 18"/></svg>'
  target = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9"/><circle cx="12" cy="12" r="5"/><circle cx="12" cy="12" r="1.2"/></svg>'
  users  = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="9" cy="8" r="3.5"/><path d="M2.5 20c0-3.6 2.9-6 6.5-6s6.5 2.4 6.5 6"/><path d="M16 4.6a3.5 3.5 0 0 1 0 6.8M18 14.4c2.2.7 3.5 2.6 3.5 5.6"/></svg>'
  wa     = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12.04 2a9.9 9.9 0 0 0-8.5 14.9L2 22l5.25-1.5A9.9 9.9 0 1 0 12.04 2Zm5.8 14.1c-.25.7-1.45 1.35-2 1.4-.5.05-1.15.07-1.85-.12a15 15 0 0 1-1.7-.63c-3-1.3-4.95-4.35-5.1-4.55-.15-.2-1.2-1.6-1.2-3.05 0-1.45.75-2.15 1.03-2.45.27-.3.6-.37.8-.37h.55c.18 0 .42-.07.65.5.25.6.85 2.05.92 2.2.07.15.12.32.02.5-.1.2-.15.32-.3.5-.15.17-.32.38-.45.5-.15.15-.3.3-.13.6.17.3.77 1.27 1.65 2.05 1.13 1 2.08 1.3 2.38 1.45.3.15.47.12.65-.07.17-.2.75-.87.95-1.17.2-.3.4-.25.67-.15.27.1 1.72.82 2.02.97.3.15.5.22.57.35.07.12.07.72-.18 1.42Z"/></svg>'
  phone  = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2Z"/></svg>'
  mail   = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></svg>'
  ig     = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 2h10a5 5 0 0 1 5 5v10a5 5 0 0 1-5 5H7a5 5 0 0 1-5-5V7a5 5 0 0 1 5-5Zm0 2a3 3 0 0 0-3 3v10a3 3 0 0 0 3 3h10a3 3 0 0 0 3-3V7a3 3 0 0 0-3-3H7Zm5 3.5a4.5 4.5 0 1 1 0 9 4.5 4.5 0 0 1 0-9Zm0 2a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5Zm5.2-3.2a1.1 1.1 0 1 1 0 2.2 1.1 1.1 0 0 1 0-2.2Z"/></svg>'
  li     = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4.98 3.5a2.5 2.5 0 1 1 0 5 2.5 2.5 0 0 1 0-5ZM3 9.75h4V21H3V9.75Zm6.5 0h3.8v1.55h.06c.53-1 1.82-2.05 3.75-2.05 4 0 4.74 2.63 4.74 6.05V21h-4v-5.1c0-1.22-.02-2.78-1.7-2.78-1.7 0-1.96 1.33-1.96 2.7V21h-4V9.75Z"/></svg>'
}

function Fmt-Date($iso) { return ([datetime]::ParseExact($iso, "yyyy-MM-dd", $null)).ToString("d MMMM yyyy", [System.Globalization.CultureInfo]::InvariantCulture) }
function ProgUrl($p) { return "/programmes/$($p.slug)/" }
function UniUrl($u) { return "/universities/$($u.slug)/" }
function ProgsBy($pred) { return @($Progs | Where-Object $pred) }

# ------------------------------------------------------------------ header / footer
function Mega-Col($title, $list) {
  $li = ($list | ForEach-Object { "<li><a href=`"$(ProgUrl $_)`">$(Esc $_.short)<small>$(Esc $Unis[$_.uni].short)</small></a></li>" }) -join ""
  return "<div><h4>$(Esc $title)</h4><ul>$li</ul></div>"
}
$mbaList = ProgsBy { $_.level -eq "mba" }; $msList = ProgsBy { $_.level -eq "masters" }; $docList = ProgsBy { $_.level -in @("doctorate","pgdiploma") }
$uniLinks = ($Unis.Values | ForEach-Object { "<li><a href=`"$(UniUrl $_)`">$(Esc $_.name)<small>$(Esc $_.country)</small></a></li>" }) -join ""
$MegaHtml = @"
<div class="mega" id="mega-programmes">
  $(Mega-Col "MBA" $mbaList)
  $(Mega-Col "Master's" $msList)
  $(Mega-Col "Doctorate and PG Diploma" $docList)
  <div><h4>Partner universities</h4><ul>$uniLinks</ul></div>
  <div class="mega-foot"><span>Not sure where to start? Use the programme finder.</span><a class="link-arrow" href="/programmes/">All $($Progs.Count) programmes <span class="arr">&rarr;</span></a></div>
</div>
"@

function Header-Html($active) {
  function cur($k) { if ($k -eq $active) { return ' aria-current="page"' } else { return "" } }
  return @"
<a class="skip-link" href="#main">Skip to main content</a>
<div class="utility"><div class="container">
  <div class="u-left"><span class="u-long"><span class="dot" aria-hidden="true"></span>Admissions advisors available on WhatsApp</span><a class="u-short" href="https://wa.me/197121.whatsapp)" rel="noopener"><span class="dot" aria-hidden="true"></span>WhatsApp an advisor</a><a class="u-hide-sm" href="tel:$($Site.phone -replace '\s','')">$(Esc $Site.phone)</a></div>
  <div class="u-right"><a href="$($Site.lms)" rel="noopener">Student login</a></div>
</div></div>
<header class="site-header"><div class="container">
  <a class="brand" href="/" aria-label="BIGNxt home"><img src="/assets/img/bignxt-logo.svg" alt="BIGNxt" width="200" height="34"></a>
  <button class="menu-toggle" type="button" aria-expanded="false" aria-controls="site-nav"><span class="t">Menu</span></button>
  <nav class="nav" id="site-nav" aria-label="Main">
    <ul>
      <li class="has-menu"><button class="nl" type="button" aria-expanded="false" aria-controls="mega-programmes">Programmes <span class="caret" aria-hidden="true"></span></button>$MegaHtml</li>
      <li><a class="nl" href="/universities/"$(cur 'universities')>Universities</a></li>
      <li><a class="nl" href="/scholarships/"$(cur 'scholarships')>Scholarships</a></li>
      <li><a class="nl" href="/success-stories/"$(cur 'stories')>Success stories</a></li>
      <li><a class="nl" href="/insights/"$(cur 'insights')>Insights</a></li>
      <li><a class="nl" href="/about/"$(cur 'about')>About</a></li>
      <li><a class="nl" href="/contact/"$(cur 'contact')>Contact</a></li>
    </ul>
    <div class="nav-cta"><a class="btn btn--sm" href="/apply/">Apply now <span class="arr" aria-hidden="true">&rarr;</span></a></div>
  </nav>
</div></header>
"@
}

$FooterHtml = @"
<footer class="site-footer"><div class="container">
  <div class="foot-grid">
    <div class="foot-brand">
      <img src="/assets/img/bignxt-logo.svg" alt="BIGNxt" width="212" height="36" loading="lazy">
      <p>Online MBA, master's and doctoral programmes from leading universities, built for professionals who are not pressing pause on their careers.</p>
      <div class="social">
        <a href="$($Site.linkedin)" rel="noopener me" aria-label="BIGNxt on LinkedIn">$($Icons.li)</a>
        <a href="$($Site.instagram)" rel="noopener me" aria-label="BIGNxt on Instagram">$($Icons.ig)</a>
        <a href="https://wa.me/$($Site.whatsapp)" rel="noopener" aria-label="Chat with BIGNxt on WhatsApp">$($Icons.wa)</a>
      </div>
    </div>
    <div><h4>Programmes</h4><ul>
      <li><a href="/programmes/?level=mba">Online MBA</a></li>
      <li><a href="/programmes/?level=masters">Master's degrees</a></li>
      <li><a href="/programmes/?level=doctorate">Doctorate (DBA)</a></li>
      <li><a href="/programmes/?level=pgdiploma">PG Diplomas</a></li>
      <li><a href="/programmes/?field=ai-data">AI and data science</a></li>
      <li><a href="/programmes/">All programmes</a></li></ul></div>
    <div><h4>Universities</h4><ul>$(($Unis.Values | ForEach-Object { "<li><a href=`"$(UniUrl $_)`">$(Esc $_.name)</a></li>" }) -join "")</ul></div>
    <div><h4>BIGNxt</h4><ul>
      <li><a href="/about/">About us</a></li>
      <li><a href="/scholarships/">Scholarships</a></li>
      <li><a href="/success-stories/">Success stories</a></li>
      <li><a href="/insights/">Insights</a></li>
      <li><a href="/contact/">Contact</a></li>
      <li><a href="/apply/">Apply</a></li>
      <li><a href="$($Site.lms)" rel="noopener">Student login</a></li></ul></div>
  </div>
  <div class="foot-bottom">
    <span>&copy; $($Site.year) BIGNxt. BIGNxt is a brand of BIG Education.</span>
    <ul><li><a href="/privacy-policy/">Privacy policy</a></li><li><a href="/terms-and-conditions/">Terms and conditions</a></li><li><a href="/refund-policy/">Refund policy</a></li></ul>
  </div>
</div></footer>
<a class="wa-float" href="https://wa.me/$($Site.whatsapp)" rel="noopener" aria-label="Chat with an admissions advisor on WhatsApp">$($Icons.wa)</a>
<div class="cookie" id="cookie" role="dialog" aria-label="Cookie preferences"><p>We use optional analytics cookies to understand how people use this site. You can accept or decline. See our <a href="/privacy-policy/">privacy policy</a>.</p><div class="row"><button class="btn btn--sm" type="button" data-consent="yes">Accept</button><button class="btn btn--sm btn--ghost" type="button" data-consent="no">Decline</button></div></div>
<script src="/assets/js/config.js"></script>
<script src="/assets/js/main.js" defer></script>
"@

# ------------------------------------------------------------------ page shell
function Page($path, $title, $desc, $body, $active = "", $schema = @(), $extraBody = "", [switch]$noindex) {
  $canon = $Site.baseUrl + $path
  $ld = ""
  foreach ($s in $schema) { $ld += "<script type=`"application/ld+json`">$(Json $s)</script>`n" }
  $robots = if ($noindex) { '<meta name="robots" content="noindex,follow">' } else { '<meta name="robots" content="index,follow,max-image-preview:large">' }
  $html = @"
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<script>document.documentElement.className="js"</script>
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>$(Esc $title)</title>
<meta name="description" content="$(Esc $desc)">
$robots
<link rel="canonical" href="$canon">
<meta property="og:type" content="website">
<meta property="og:site_name" content="BIGNxt">
<meta property="og:title" content="$(Esc $title)">
<meta property="og:description" content="$(Esc $desc)">
<meta property="og:url" content="$canon">
<meta property="og:image" content="$($Site.baseUrl)/assets/img/og-default.png">
<meta name="twitter:card" content="summary_large_image">
<meta name="theme-color" content="#002F76">
<link rel="icon" type="image/png" href="/assets/img/favicon-192.png">
<link rel="apple-touch-icon" href="/assets/img/favicon-192.png">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,400;0,9..40,500;0,9..40,700&family=Fraunces:ital,opsz,wght@0,9..144,400;0,9..144,500;1,9..144,400;1,9..144,500&display=swap">
<link rel="stylesheet" href="/assets/css/styles.css">
$ld</head>
<body>
$(Header-Html $active)
<main id="main">
$body
</main>
$extraBody
$FooterHtml
</body>
</html>
"@
  $rel = if ($path -eq "/") { "index.html" } else { ($path.Trim("/") + "/index.html") }
  Save $rel $html
  if (-not $noindex) { [void]$script:Sitemap.Add(@{ loc = $canon; pri = $(if ($path -eq "/") { "1.0" } elseif ($path -like "/programmes/*" -and $path -ne "/programmes/") { "0.9" } else { "0.7" }) }) }
}

function Crumbs($items) {
  $li = ""; $i = 0
  foreach ($it in $items) {
    $i++
    if ($it.url) { $li += "<li><a href=`"$($it.url)`">$(Esc $it.name)</a></li>" } else { $li += "<li aria-current=`"page`">$(Esc $it.name)</li>" }
  }
  return "<nav class=`"crumbs`" aria-label=`"Breadcrumb`"><ol>$li</ol></nav>"
}
function Crumb-Schema($items) {
  $els = @(); $i = 0
  foreach ($it in $items) { $i++; $e = @{ "@type" = "ListItem"; position = $i; name = $it.name }; if ($it.url) { $e.item = $Site.baseUrl + $it.url }; $els += $e }
  return @{ "@type" = "BreadcrumbList"; itemListElement = $els }
}
function Faq-Html($faqs) {
  $d = ($faqs | ForEach-Object { "<details><summary>$(Esc $_.q)</summary><div class=`"ans`"><p>$(Esc $_.a)</p></div></details>" }) -join "`n"
  return "<div class=`"faq`">$d</div>"
}
function Faq-Schema($faqs) {
  return @{ "@type" = "FAQPage"; mainEntity = @($faqs | ForEach-Object { @{ "@type" = "Question"; name = $_.q; acceptedAnswer = @{ "@type" = "Answer"; text = $_.a } } }) }
}

# ------------------------------------------------------------------ components
function Lead-Form($heading, $sub, $programme = "", $id = "enquire", $btn = "Talk to an advisor") {
  $opts = '<option value="">Select your country</option>' + (($Countries | ForEach-Object { "<option>$(Esc $_)</option>" }) -join "")
  $po = '<option value="">Not sure yet</option>'
  foreach ($u in $Unis.Values) {
    $po += "<optgroup label=`"$(Esc $u.name)`">" + ((ProgsBy { $_.uni -eq $u.key } | ForEach-Object { "<option>$(Esc $_.title)</option>" }) -join "") + "</optgroup>"
  }
  $exp = "<option value=`"`">Select experience</option><option>0 to 2 years</option><option>3 to 5 years</option><option>6 to 10 years</option><option>11 to 15 years</option><option>15+ years</option>"
  $pd = if ($programme) { " data-programme=`"$(Esc $programme)`"" } else { "" }
  return @"
<form class="lead-form lead" id="$id" novalidate$pd>
  <h3>$(Esc $heading)</h3>
  <p class="form-note" style="margin:0 0 16px">$(Esc $sub)</p>
  <div class="two">
    <div class="field"><label for="$id-name">Full name <span class="req" aria-hidden="true">*</span></label><input type="text" id="$id-name" name="name" autocomplete="name" required></div>
    <div class="field"><label for="$id-phone">Phone / WhatsApp <span class="req" aria-hidden="true">*</span></label><input type="tel" id="$id-phone" name="phone" autocomplete="tel" placeholder="+971 5X XXX XXXX" required></div>
  </div>
  <div class="field"><label for="$id-email">Email <span class="req" aria-hidden="true">*</span></label><input type="email" id="$id-email" name="email" autocomplete="email" required></div>
  <div class="two">
    <div class="field"><label for="$id-country">Country <span class="req" aria-hidden="true">*</span></label><select id="$id-country" name="country" autocomplete="country-name" required>$opts</select></div>
    <div class="field"><label for="$id-exp">Work experience <span class="req" aria-hidden="true">*</span></label><select id="$id-exp" name="experience" required>$exp</select></div>
  </div>
  <div class="field"><label for="$id-prog">Programme of interest</label><select id="$id-prog" name="programme">$po</select></div>
  <div class="hp" aria-hidden="true"><label>Company<input type="text" name="company" tabindex="-1" autocomplete="off"></label></div>
  <label class="consent"><input type="checkbox" name="consent" required><span>I agree to be contacted by BIGNxt and its associates about my enquiry by email, phone, SMS or WhatsApp. We never sell your details. See our <a href="/privacy-policy/">privacy policy</a>.</span></label>
  <button class="btn btn--block" type="submit">$(Esc $btn) <span class="arr" aria-hidden="true">&rarr;</span></button>
  <div class="form-status" role="status" aria-live="polite"></div>
</form>
"@
}

function Prog-Card($p, $eager = $false) {
  $u = $Unis[$p.uni]
  $badge = if ($p.status -eq "open") { '<span class="badge badge--open">Admissions open</span>' } else { '<span class="badge badge--closed">Admissions closed</span>' }
  $search = ("$($p.title) $($p.short) $($u.name) $($u.short) $($Levels[$p.level]) " + (($p.fields | ForEach-Object { $Fields[$_] }) -join " ")).ToLower()
  return @"
<article class="pcard" data-level="$($p.level)" data-fields="$($p.fields -join ' ')" data-uni="$($p.uni)" data-status="$($p.status)" data-search="$(Esc $search)">
  <div class="top">$(Logo $p.uni "" $eager)$badge</div>
  <h3><a href="$(ProgUrl $p)">$(Esc $p.title)</a></h3>
  <p class="uni">$(Esc $u.name) &middot; $(Esc $u.degree)</p>
  <ul class="facts"><li>$(Esc $p.duration)</li><li>$(Esc $p.credits)</li><li>$(Esc $p.delivery)</li></ul>
  <span class="more">View programme <span class="arr" aria-hidden="true">&rarr;</span></span>
</article>
"@
}

function Cta-Band($heading, $text, $programme = "") {
  return @"
<section class="section--tight"><div class="container"><div class="cta-band reveal" id="talk">
  <div><span class="eyebrow" style="color:#fff">Talk to an advisor</span><h2>$(Esc $heading)</h2><p>$(Esc $text)</p>
  <ul class="ticks"><li>Free, no-obligation guidance</li><li>Programme shortlist and eligibility check</li><li>Scholarship and instalment options explained</li></ul></div>
  $(Lead-Form "Request a call back" "Tell us a little about you. An admissions advisor will reply, usually within one working day." $programme "enquire")
</div></div></section>
"@
}

function Org-Schema() {
  return @{
    "@context" = "https://schema.org"; "@type" = "EducationalOrganization"; "@id" = "$($Site.baseUrl)/#org"
    name = "BIGNxt"; url = $Site.baseUrl; logo = "$($Site.baseUrl)/assets/img/bignxt-logo.svg"
    description = "BIGNxt connects working professionals with online MBA, master's and doctoral programmes from leading universities."
    parentOrganization = @{ "@type" = "Organization"; name = "BIG Education" }
    email = $Site.email; telephone = $Site.phone
    sameAs = @($Site.linkedin, $Site.instagram)
    contactPoint = @{ "@type" = "ContactPoint"; contactType = "admissions"; telephone = $Site.phone; email = $Site.email; availableLanguage = @("English","Arabic") }
  }
}

# ================================================================== HOME
$feat = @("master-of-business-administration-mba","mba-executive-management","master-of-artificial-intelligence-and-applied-data-science","master-of-fintech-and-digital-finance","doctor-of-business-administration-dba","mba-in-international-business") | ForEach-Object { $s = $_; $Progs | Where-Object { $_.slug -eq $s } }
$cardsFeat = ($feat | ForEach-Object { Prog-Card $_ }) -join "`n"
$logoRail = ($Unis.Values | ForEach-Object { "<li><a href=`"$(UniUrl $_)`" aria-label=`"$(Esc $_.name)`">$(Logo $_.key '' $true)</a></li>" }) -join ""
$lvOpt = '<option value="">Any level</option>' + (($Levels.Keys | ForEach-Object { "<option value=`"$_`">$(Esc $Levels[$_])</option>" }) -join "")
$fdOpt = '<option value="">Any field</option>' + (($Fields.Keys | ForEach-Object { "<option value=`"$_`">$(Esc $Fields[$_])</option>" }) -join "")
$nMba = $mbaList.Count; $nMs = $msList.Count; $nDoc = $docList.Count
function Lv-List($list) { return ($list | Select-Object -First 4 | ForEach-Object { "<li>$(Esc $_.short)</li>" }) -join "" }
$stepsHtml = ($Steps | ForEach-Object { "<li><h3>$(Esc $_.h)</h3><p>$(Esc $_.d)</p></li>" }) -join ""
$whyHtml = ($Why | ForEach-Object { "<div class=`"why reveal`"><div class=`"ic`">$($Icons[$_.ic])</div><h3>$(Esc $_.h)</h3><p>$(Esc $_.d)</p></div>" }) -join ""
$schHtml = ($Scholarships | ForEach-Object { "<div class=`"sch`"><strong>$(Esc $_.h)</strong><span>$(Esc $_.short)</span></div>" }) -join ""
$storyHtml = ($Stories | ForEach-Object { "<figure class=`"story reveal`" style=`"margin:0`"><p class=`"story-text`">$(Esc $_.blurb)</p><figcaption class=`"who`"><span class=`"avatar`" aria-hidden=`"true`">$(Esc $_.initials)</span><span><b>$(Esc $_.name)</b><small>$(Esc $_.prog)</small></span></figcaption></figure>" }) -join ""
function Post-Card($po) { return "<article class=`"post reveal`"><div class=`"art art--$($po.art)`" aria-hidden=`"true`"><span>$(Esc $po.tag)</span></div><div class=`"body`"><time datetime=`"$($po.date)`">$(Fmt-Date $po.date) &middot; $(Esc $po.read)</time><h3><a href=`"/insights/$($po.slug)/`">$(Esc $po.title)</a></h3><p>$(Esc $po.desc)</p></div></article>" }
$postHtml = ($Posts | ForEach-Object { Post-Card $_ }) -join ""

$homeBody = @"
<section class="hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  <div>
    <span class="eyebrow">Online MBA &middot; Master's &middot; DBA</span>
    <h1><span class="line">Your <em class="next">next</em></span> <span class="line">starts now.</span></h1>
    <p class="lede">Earn a European, Canadian or American degree from a leading university, online, around your job. Compare $($Progs.Count) programmes from $($Unis.Count) partner universities and talk to an advisor who will help you choose.</p>
    <div class="hero-cta"><a class="btn" href="/programmes/">Explore programmes <span class="arr" aria-hidden="true">&rarr;</span></a><a class="btn btn--ghost" href="/scholarships/">See scholarships</a></div>
    <div class="hero-proof">
      <div><strong>$($Progs.Count)</strong>programmes to compare</div>
      <div><strong>$($Unis.Count)</strong>partner universities</div>
      <div><strong>9&ndash;36</strong>months to complete</div>
    </div>
  </div>
  <form class="finder" id="finder" aria-labelledby="finder-h">
    <h2 id="finder-h">Find your next programme</h2>
    <p class="sub">Two quick choices. We will show you the programmes that fit.</p>
    <div class="field"><label for="fl">I want to study</label><select id="fl" name="level">$lvOpt</select></div>
    <div class="field"><label for="ff">In the field of</label><select id="ff" name="field">$fdOpt</select></div>
    <button class="btn btn--block" type="submit">Show programmes <span class="arr" aria-hidden="true">&rarr;</span></button>
    <div class="chips" role="group" aria-label="Popular searches"><a class="chip" href="/programmes/?level=mba">Online MBA</a><a class="chip" href="/programmes/?level=doctorate">DBA</a><a class="chip" href="/programmes/?field=ai-data">AI and data</a><a class="chip" href="/programmes/?field=fintech">FinTech</a><a class="chip" href="/programmes/?field=healthcare">Healthcare</a></div>
  </form>
</div></section>

<section class="logo-rail" aria-label="Partner universities"><div class="container"><p class="cap">Degrees awarded by our partner universities</p><ul class="logos">$logoRail</ul></div></section>

<section class="section"><div class="container">
  <div class="sec-head"><span class="eyebrow">Choose your level</span><h2>Three ways to take your <em class="next">next</em> step</h2><p>Whether you are stepping into management, specialising in a technical field, or aiming for a doctorate, there is a route that fits around your work.</p></div>
  <div class="level-grid">
    <a class="level-card reveal" href="/programmes/?level=mba"><span class="num" aria-hidden="true">01</span><h3>Online MBA</h3><p>$nMba MBA programmes, from 12 months, with specialisations and capstone projects.</p><ul>$(Lv-List $mbaList)</ul><span class="foot">Explore MBAs <span aria-hidden="true">&rarr;</span></span></a>
    <a class="level-card reveal" href="/programmes/?level=masters"><span class="num" aria-hidden="true">02</span><h3>Master's degrees</h3><p>$nMs master's programmes in AI, data, FinTech and computing.</p><ul>$(Lv-List $msList)</ul><span class="foot">Explore master's <span aria-hidden="true">&rarr;</span></span></a>
    <a class="level-card reveal" href="/programmes/?level=doctorate"><span class="num" aria-hidden="true">03</span><h3>Doctorate and PG Diploma</h3><p>Two DBAs for senior leaders and two nine-month postgraduate diplomas.</p><ul>$(Lv-List $docList)</ul><span class="foot">Explore doctorates <span aria-hidden="true">&rarr;</span></span></a>
  </div>
</div></section>

<section class="section section--paper2"><div class="container">
  <div class="sec-head row-between" style="max-width:none"><div style="max-width:700px"><span class="eyebrow">Featured programmes</span><h2>Popular with working professionals</h2></div><a class="link-arrow" href="/programmes/">View all $($Progs.Count) programmes <span class="arr" aria-hidden="true">&rarr;</span></a></div>
  <div class="prog-grid">$cardsFeat</div>
  <div class="bach" style="margin-top:40px"><p>Looking for a bachelor's degree?<small>Undergraduate programmes are offered through BIG Academy.</small></p><a class="btn btn--navy btn--sm" href="$($Site.bachelors)" rel="noopener">Visit BIG Academy <span class="arr" aria-hidden="true">&rarr;</span></a></div>
</div></section>

<section class="section section--dark section--slant-both"><div class="container">
  <div class="sec-head"><span class="eyebrow">Why BIGNxt</span><h2>A smarter way to earn a world-class qualification</h2><p>We connect ambitious professionals with respected universities, and we stay with you from your first question to your final project.</p></div>
  <div class="why-grid">$whyHtml</div>
</div></section>

<section class="section"><div class="container">
  <div class="sec-head center"><span class="eyebrow" style="justify-content:center">How it works</span><h2>From first question to first lecture</h2></div>
  <ol class="steps reveal">$stepsHtml</ol>
</div></section>

<section class="section section--paper2"><div class="container">
  <div class="sec-head row-between" style="max-width:none"><div style="max-width:700px"><span class="eyebrow">Scholarships</span><h2>Rewarding experience, results and background</h2><p>Five scholarship routes can reduce the cost of your programme.</p></div><a class="link-arrow" href="/scholarships/">See eligibility <span class="arr" aria-hidden="true">&rarr;</span></a></div>
  <div class="sch-grid">$schHtml</div>
</div></section>

<section class="section"><div class="container">
  <div class="sec-head row-between" style="max-width:none"><div style="max-width:700px"><span class="eyebrow">Success stories</span><h2>Learners who made their next move</h2></div><a class="link-arrow" href="/success-stories/">More stories <span class="arr" aria-hidden="true">&rarr;</span></a></div>
  <div class="story-grid">$storyHtml</div>
</div></section>

<section class="section section--paper2"><div class="container">
  <div class="sec-head row-between" style="max-width:none"><div style="max-width:700px"><span class="eyebrow">Insights</span><h2>Guides for choosing your programme</h2></div><a class="link-arrow" href="/insights/">All insights <span class="arr" aria-hidden="true">&rarr;</span></a></div>
  <div class="post-grid">$postHtml</div>
</div></section>

<section class="section"><div class="container narrow">
  <div class="sec-head center"><span class="eyebrow" style="justify-content:center">Questions</span><h2>Frequently asked questions</h2></div>
  $(Faq-Html $HomeFaq)
</div></section>

$(Cta-Band "Ready to start your next chapter?" "Tell us where you are and where you want to be. We will recommend programmes, check your eligibility and explain scholarships and payment options.")
"@
Page "/" "BIGNxt | Online MBA, Master's and DBA from Leading Universities" "Your next starts now. Earn an online MBA, master's or DBA from European, Canadian and American universities, built for working professionals. Compare and apply." $homeBody "" @((Org-Schema), @{ "@context" = "https://schema.org"; "@type" = "WebSite"; url = $Site.baseUrl; name = "BIGNxt" }, (@{ "@context" = "https://schema.org" } + (Faq-Schema $HomeFaq)))

# ================================================================== PROGRAMMES LISTING
$lvChips = '<button class="chip" type="button" data-filter="level" data-value="" aria-pressed="true">All</button>' + (($Levels.Keys | ForEach-Object { "<button class=`"chip`" type=`"button`" data-filter=`"level`" data-value=`"$_`" aria-pressed=`"false`">$(Esc $Levels[$_])</button>" }) -join "")
$fdChips = '<button class="chip" type="button" data-filter="field" data-value="" aria-pressed="true">All</button>' + (($Fields.Keys | ForEach-Object { "<button class=`"chip`" type=`"button`" data-filter=`"field`" data-value=`"$_`" aria-pressed=`"false`">$(Esc $Fields[$_])</button>" }) -join "")
$uniOpts = '<option value="">All universities</option>' + (($Unis.Values | ForEach-Object { "<option value=`"$($_.key)`">$(Esc $_.name)</option>" }) -join "")
$allCards = ($Progs | ForEach-Object { Prog-Card $_ }) -join "`n"
$crumbsP = @(@{name="Home";url="/"}, @{name="Programmes"})
$progBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsP)
  <span class="eyebrow">Programmes</span>
  <h1>Find the programme for your <em class="next">next</em> step</h1>
  <p class="lede">Filter $($Progs.Count) online programmes by level, field and university. Every programme page shows the awarding institution, credits, curriculum and entry requirements.</p>
</div></section>
<section class="section--tight"><div class="container">
  <div class="filter-bar" role="search" aria-label="Filter programmes">
    <div class="filter-top">
      <div class="field" style="margin:0"><label for="f-q">Search</label><input type="search" id="f-q" placeholder="e.g. MBA, data, healthcare"></div>
      <div class="field" style="margin:0"><label for="f-uni">University</label><select id="f-uni">$uniOpts</select></div>
      <label class="chip" style="align-self:end"><input type="checkbox" id="f-open" style="accent-color:#002F76"> Admissions open only</label>
    </div>
    <div class="filter-row"><span class="lbl">Level</span><div class="chips" role="group" aria-label="Level">$lvChips</div></div>
    <div class="filter-row"><span class="lbl">Field</span><div class="chips" role="group" aria-label="Field">$fdChips</div></div>
  </div>
  <p class="result-count" id="result-count" aria-live="polite">$($Progs.Count) programmes</p>
  <div class="prog-grid" id="prog-results">$allCards</div>
  <div class="empty" id="empty"><h3>No programmes match those filters</h3><p>Try removing a filter, or talk to an advisor and we will shortlist for you.</p><button class="btn btn--sm" type="button" id="f-reset">Reset filters</button></div>
  <div class="bach" style="margin-top:48px"><p>Looking for a bachelor's degree?<small>Undergraduate programmes are offered through BIG Academy.</small></p><a class="btn btn--navy btn--sm" href="$($Site.bachelors)" rel="noopener">Visit BIG Academy <span class="arr" aria-hidden="true">&rarr;</span></a></div>
</div></section>
$(Cta-Band "Not sure which programme fits?" "An advisor can compare options for your background, goals and budget.")
"@
$listSchema = @{ "@context" = "https://schema.org"; "@type" = "ItemList"; name = "BIGNxt online programmes"; itemListElement = @(for ($i = 0; $i -lt $Progs.Count; $i++) { @{ "@type" = "ListItem"; position = $i + 1; url = $Site.baseUrl + (ProgUrl $Progs[$i]); name = $Progs[$i].title } }) }
Page "/programmes/" "Online MBA, Master's and DBA Programmes | BIGNxt" "Compare $($Progs.Count) online MBA, master's, DBA and postgraduate diploma programmes from $($Unis.Count) partner universities. Filter by level, field and university." $progBody "" @($listSchema, @{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsP))

# ================================================================== PROGRAMME DETAIL
foreach ($p in $Progs) {
  $u = $Unis[$p.uni]
  $isOpen = ($p.status -eq "open")
  $crumbs = @(@{name="Home";url="/"}, @{name="Programmes";url="/programmes/"}, @{name=$p.title})
  $statusBadge = if ($isOpen) { '<span class="badge badge--open">Admissions open</span>' } else { '<span class="badge badge--closed">Admissions closed</span>' }
  $applyTxt = if ($isOpen) { "Apply now" } else { "Register your interest" }
  $deadline = if ($isOpen) { "<div><dt>Next application deadline</dt><dd>$(Esc $Site.applyBy)</dd></div>" } else { "<div><dt>Admissions</dt><dd>Closed, register interest</dd></div>" }
  $hl = ($p.highlights | ForEach-Object { "<div class=`"hl`">$(Esc $_)</div>" }) -join ""
  $aud = ($p.audience | ForEach-Object { "<li>$(Esc $_)</li>" }) -join ""
  $currIdx = 0
  $curr = ($p.curriculum | ForEach-Object {
    $currIdx++; $open = if ($currIdx -eq 1) { " open" } else { "" }
    $cl = if ($_.cols) { ' class="cols"' } else { "" }
    "<details$open><summary>$(Esc $_.h)</summary><ul$cl>" + (($_.items | ForEach-Object { "<li>$(Esc $_)</li>" }) -join "") + "</ul></details>"
  }) -join ""
  $specBlock = ""
  if ($p.specs.Count -gt 0) {
    $sl = if ($p.level -eq "doctorate") { "Areas of focus" } else { "Specialisations" }
    $specBlock = "<section class=`"block`" id=`"specialisations`"><h2>$sl</h2><p>Choose the area that matches your goals.</p><div class=`"spec-grid`">" + (($p.specs | ForEach-Object { "<div class=`"spec`"><h3>$(Esc $_.h)</h3><p>$(Esc $_.d)</p></div>" }) -join "") + "</div></section>"
  }
  $elig = ($p.eligibility | ForEach-Object { "<div class=`"e`"><h3>$(Esc $_.h)</h3><p>$(Esc $_.d)</p></div>" }) -join ""
  $subSpec = if ($p.specs.Count -gt 0) { "<li><a href=`"#specialisations`">$(if ($p.level -eq 'doctorate') {'Areas of focus'} else {'Specialisations'})</a></li>" } else { "" }
  $faqs = @(
    @{q="How long is the $($p.title)?"; a="The programme takes $($p.duration) and is delivered $($p.delivery.ToLower() -replace '^100% online$','100% online'). It is worth $($p.credits)."},
    @{q="Who awards the degree?"; a="The qualification is awarded by $($u.name) ($($u.country)). It is a $($u.degree.ToLower())."},
    @{q="What are the entry requirements?"; a=(($p.eligibility | Select-Object -First 3 | ForEach-Object { "$($_.h): $($_.d)" }) -join " ")}
  ) + $ProgFaqCommon
  if (-not $isOpen) { $faqs = @(@{q="Is admission open?"; a="Admission to this programme is currently closed. Register your interest and an advisor will contact you when the next intake opens."}) + $faqs }
  $stepsP = @("Enquire and confirm your fit","Submit your application and documents","Interview and document verification","Receive your offer letter","Pay fees and start learning")
  $stepsPh = ($stepsP | ForEach-Object { "<li><h3>$(Esc $_)</h3></li>" }) -join ""
  $related = @($Progs | Where-Object { $_.slug -ne $p.slug -and ($_.level -eq $p.level -or ($_.fields | Where-Object { $p.fields -contains $_ })) } | Select-Object -First 3)
  $relHtml = ($related | ForEach-Object { Prog-Card $_ }) -join ""
  $title = "$($p.title) | Online, $($p.duration) | BIGNxt"
  if ($title.Length -gt 68) { $title = "$($p.short) | Online, $($p.duration) | BIGNxt" }
  $body = @"
<section class="prog-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbs)
  <div class="grid">
    <div>
      <div class="uni-line">$(Logo $p.uni "" $true)$statusBadge</div>
      <h1>$(Esc $p.h1)</h1>
      <p class="lede">$(Esc $p.tagline)</p>
      <p>$(Esc $p.summary)</p>
      <div class="hero-cta"><a class="btn" href="#enquire">$applyTxt <span class="arr" aria-hidden="true">&rarr;</span></a><a class="btn btn--ghost" href="#curriculum">View curriculum</a></div>
    </div>
    <aside class="glance" aria-label="Programme at a glance">
      <h2>At a glance</h2>
      <dl>
        <div><dt>Level</dt><dd>$(Esc $Levels[$p.level])</dd></div>
        <div><dt>Duration</dt><dd>$(Esc $p.duration)</dd></div>
        <div><dt>Credits</dt><dd>$(Esc $p.credits)</dd></div>
        <div><dt>Delivery</dt><dd>$(Esc $p.delivery)</dd></div>
        <div><dt>Awarded by</dt><dd>$(Esc $u.short)</dd></div>
        $deadline
      </dl>
      <a class="btn btn--block" href="#enquire">$applyTxt <span class="arr" aria-hidden="true">&rarr;</span></a>
      <a class="btn btn--ghost btn--block" href="https://wa.me/$($Site.whatsapp)?text=$([uri]::EscapeDataString("Hello BIGNxt, I have a question about the $($p.title)."))" rel="noopener">Chat on WhatsApp</a>
    </aside>
  </div>
</div></section>
<nav class="subnav" aria-label="On this page"><div class="container"><ul>
  <li><a href="#overview">Overview</a></li><li><a href="#curriculum">Curriculum</a></li>$subSpec<li><a href="#eligibility">Eligibility</a></li><li><a href="#how-to-apply">How to apply</a></li><li><a href="#university">University</a></li><li><a href="#faqs">FAQs</a></li>
</ul></div></nav>
<div class="container prog-body">
  <section class="block" id="overview"><h2>Why this programme</h2><p style="max-width:46em">$(Esc $p.summary)</p><div class="hl-grid">$hl</div><h3 style="margin-top:2em">Who it is for</h3><ul class="audience">$aud</ul></section>
  <section class="block" id="curriculum"><h2>Curriculum</h2><p>$(Esc $p.credits) over $(Esc $p.duration).</p><div class="curr">$curr</div></section>
  $specBlock
  <section class="block" id="eligibility"><h2>Eligibility and entry requirements</h2><p>Not sure you qualify? Ask an advisor. Some routes accept professional experience.</p><div class="elig">$elig</div></section>
  <section class="block" id="how-to-apply"><h2>How to apply</h2><ol class="steps steps--5" style="margin-top:28px">$stepsPh</ol></section>
  <section class="block" id="university"><h2>About $(Esc $u.name)</h2><div class="uni-card">$(Logo $p.uni)<div><p style="margin-bottom:.8em">$(Esc $u.about[0])</p><a class="link-arrow" href="$(UniUrl $u)">More about $(Esc $u.short) <span class="arr" aria-hidden="true">&rarr;</span></a></div></div></section>
  <section class="block" id="faqs"><h2>Frequently asked questions</h2><div style="margin-top:22px">$(Faq-Html $faqs)</div></section>
</div>
$(Cta-Band "Start your $($p.short) journey" "Talk to an admissions advisor about entry requirements, scholarships and the next intake." $p.title)
<section class="section section--paper2"><div class="container"><div class="sec-head"><h2>You may also like</h2></div><div class="prog-grid">$relHtml</div></div></section>
"@
  $sticky = "<div class=`"sticky-apply`"><a class=`"btn`" href=`"#enquire`">$applyTxt</a><a class=`"btn btn--ghost`" href=`"https://wa.me/$($Site.whatsapp)`" rel=`"noopener`">WhatsApp</a></div>"
  $course = @{
    "@type" = "Course"; name = $p.title; description = $p.summary; url = $Site.baseUrl + (ProgUrl $p)
    provider = @{ "@type" = "CollegeOrUniversity"; name = $u.name }
    educationalCredentialAwarded = $p.credential; timeRequired = $p.iso; inLanguage = "en"
    hasCourseInstance = @{ "@type" = "CourseInstance"; courseMode = "online"; courseWorkload = $p.iso }
  }
  $graph = @{ "@context" = "https://schema.org"; "@graph" = @($course, (Crumb-Schema $crumbs), (Faq-Schema $faqs)) }
  Page (ProgUrl $p) $title $p.desc $body "" @($graph) $sticky
}

# ================================================================== UNIVERSITIES
$uniCards = ($Unis.Values | ForEach-Object {
  $u = $_; $n = @($Progs | Where-Object { $_.uni -eq $u.key }).Count
  "<article class=`"ucard reveal`">$(Logo $u.key 'lg')<h3><a href=`"$(UniUrl $u)`">$(Esc $u.name)</a></h3><p>$(Esc $u.tagline)</p><div class=`"meta`"><span>$(Esc $u.country)</span><span>$n programme$(if ($n -ne 1) {'s'})</span><span>$(Esc $u.degree)</span></div></article>"
}) -join ""
$crumbsU = @(@{name="Home";url="/"}, @{name="Universities"})
$uniBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsU)<span class="eyebrow">Partner universities</span>
  <h1>Degrees from universities in <em class="next">Europe</em>, Canada and the USA</h1>
  <p class="lede">BIGNxt works with $($Unis.Count) universities to bring their programmes online. Your degree is awarded by the university, not by BIGNxt.</p>
</div></section>
<section class="section--tight"><div class="container"><div class="uni-grid">$uniCards</div></div></section>
$(Cta-Band "Which university is right for you?" "We can compare awarding institutions, credit frameworks and entry requirements for your goals.")
"@
Page "/universities/" "Partner Universities for Online MBA, Master's and DBA | BIGNxt" "Meet the $($Unis.Count) partner universities behind BIGNxt programmes: GEM Alpine Business School, Royal Roads University, EU Global, American Imperial University and Eucléa." $uniBody "universities" @(@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsU))

foreach ($u in $Unis.Values) {
  $list = @($Progs | Where-Object { $_.uni -eq $u.key })
  $crumbs = @(@{name="Home";url="/"}, @{name="Universities";url="/universities/"}, @{name=$u.name})
  $cards = ($list | ForEach-Object { Prog-Card $_ }) -join ""
  $stats = ($u.stats | ForEach-Object { "<div class=`"stat`"><strong>$(Esc $_.k)</strong><span>$(Esc $_.v)</span></div>" }) -join ""
  $about = ($u.about | ForEach-Object { "<p>$(Esc $_)</p>" }) -join ""
  $rec = ""
  if ($u.recog.Count -gt 0) { $rec = "<h3 style=`"margin-top:1.6em`">Recognition</h3><div class=`"spec-grid`">" + (($u.recog | ForEach-Object { "<div class=`"spec`"><h3>$(Esc $_.h)</h3><p>$(Esc $_.d)</p></div>" }) -join "") + "</div>" }
  $memb = if ($u.memb) { "<p style=`"margin-top:1.2em`">$(Esc $u.memb)</p>" } else { "" }
  $body = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbs)
  <div style="margin-bottom:18px">$(Logo $u.key '' $true)</div>
  <h1>$(Esc $u.h1)</h1>
  <p class="lede">$(Esc $u.tagline)</p>
  <div class="hero-cta"><a class="btn" href="#programmes">View programmes <span class="arr" aria-hidden="true">&rarr;</span></a><a class="btn btn--ghost" href="#talk">Talk to an advisor</a></div>
</div></section>
<section class="section--tight" id="programmes"><div class="container"><div class="sec-head"><h2>Programmes from $(Esc $u.short)</h2></div><div class="prog-grid">$cards</div></div></section>
<section class="section"><div class="container narrow">
  <h2>About $(Esc $u.name)</h2>$about$memb$rec
  <div class="stat-row">$stats</div>
</div></section>
<section class="section section--paper2"><div class="container narrow"><div class="sec-head"><h2>Frequently asked questions</h2></div>$(Faq-Html $u.faq)</div></section>
$(Cta-Band "Study with $($u.short) through BIGNxt" "Ask about entry requirements, scholarships and the next intake.")
"@
  $orgS = @{ "@context" = "https://schema.org"; "@type" = "CollegeOrUniversity"; name = $u.name; address = @{ "@type" = "PostalAddress"; addressCountry = $u.country } }
  Page (UniUrl $u) "$(if ($u.seo) { $u.seo } else { $u.name }): Online Programmes | BIGNxt" $u.desc $body "universities" @($orgS, (@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbs)), (@{ "@context" = "https://schema.org" } + (Faq-Schema $u.faq)))
}

# ================================================================== SCHOLARSHIPS
$crumbsS = @(@{name="Home";url="/"}, @{name="Scholarships"})
$schItems = ($Scholarships | ForEach-Object { "<div class=`"sch-item reveal`"><h3>$(Esc $_.h)</h3><ul>" + (($_.items | ForEach-Object { "<li>$(Esc $_)</li>" }) -join "") + "</ul></div>" }) -join ""
$schTerms = ($ScholarshipTerms | ForEach-Object { "<p><strong>$(Esc $_.h).</strong> $(Esc $_.d)</p>" }) -join ""
$schBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsS)<span class="eyebrow">Scholarships</span>
  <h1>Rewarding ambition, <em class="next">experience</em> and excellence</h1>
  <p class="lede">Our scholarship routes support learners from different backgrounds who show academic merit, professional experience or a qualifying circumstance.</p>
  <div class="hero-cta"><a class="btn" href="/apply/">Apply now <span class="arr" aria-hidden="true">&rarr;</span></a><a class="btn btn--ghost" href="/contact/">Ask about eligibility</a></div>
</div></section>
<section class="section--tight"><div class="container"><div class="sch-list">$schItems</div>
  <div class="notice" style="margin-top:28px"><h3>Terms that apply to all scholarships</h3>$schTerms</div></div></section>
$(Cta-Band "Check which scholarship you qualify for" "Share your background and an advisor will confirm the best route for you.")
"@
Page "/scholarships/" "Scholarships for Online MBA, Master's and DBA | BIGNxt" "Five BIGNxt scholarship routes: mature entry, prior qualification, special bursary for selected African countries, academic merit and alumni." $schBody "scholarships" @(@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsS))

# ================================================================== SUCCESS STORIES
$crumbsT = @(@{name="Home";url="/"}, @{name="Success stories"})
$storyBig = ($Stories | ForEach-Object { "<figure class=`"story reveal`" style=`"margin:0`"><p class=`"story-text`">$(Esc $_.blurb)</p><p style=`"color:var(--muted);margin:0`">$(Esc $_.blurb)</p><figcaption class=`"who`"><span class=`"avatar`" aria-hidden=`"true`">$(Esc $_.initials)</span><span><b>$(Esc $_.name)</b><small>$(Esc $_.prog)</small></span></figcaption></figure>" }) -join ""
$storyBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsT)<span class="eyebrow">Success stories</span>
  <h1>Real stories, real <em class="next">next</em> steps</h1>
  <p class="lede">See how learners are changing their careers with a degree that fits around their lives.</p>
</div></section>
<section class="section--tight"><div class="container"><div class="story-grid">$storyBig</div></div></section>
$(Cta-Band "Write your own story" "Talk to an advisor about the programme that fits where you want to go next.")
"@
Page "/success-stories/" "Success Stories from BIGNxt Learners | BIGNxt" "Read how BIGNxt learners advanced their careers with online MBA and MSc programmes while continuing to work." $storyBody "stories" @(@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsT))

# ================================================================== ABOUT
$crumbsA = @(@{name="Home";url="/"}, @{name="About"})
$aboutBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsA)<span class="eyebrow">About BIGNxt</span>
  <h1>We help ambitious professionals make their <em class="next">next</em> move</h1>
  <p class="lede">BIGNxt connects professionals with world-class universities, so you can learn without pressing pause on your career.</p>
</div></section>
<section class="section--tight"><div class="container">
  <div class="level-grid level-grid--2">
    <div class="level-card reveal" style="cursor:default"><h3>Our vision</h3><p style="color:var(--ink);font-size:1.15rem">To unlock global opportunities for every ambitious learner by making world-class education flexible, attainable and truly transformative.</p></div>
    <div class="level-card reveal" style="cursor:default"><h3>Our mission</h3><ul><li>Deliver internationally recognised degrees in flexible, job-friendly formats.</li><li>Bridge the gap between professional goals and academic growth.</li><li>Enable ambitious learners to compete, lead and thrive globally.</li></ul></div>
  </div>
</div></section>
<section class="section section--dark section--slant-both"><div class="container">
  <div class="sec-head"><span class="eyebrow">What makes BIGNxt different</span><h2>Not just an online education provider. A growth partner.</h2></div>
  <div class="why-grid why-grid--3">$((($Why | Select-Object -First 3) | ForEach-Object { "<div class=`"why`"><div class=`"ic`">$($Icons[$_.ic])</div><h3>$(Esc $_.h)</h3><p>$(Esc $_.d)</p></div>" }) -join "")</div>
</div></section>
<section class="section"><div class="container narrow">
  <h2>Part of BIG Education</h2>
  <p>BIGNxt is a brand of BIG Education, a global higher-education group with a presence in 8 countries and 20+ campuses. BIG Education works through diverse pathway programmes and strong university partnerships, with a commitment to quality and learner support.</p>
  <p>BIGNxt is the group's online postgraduate brand. Undergraduate programmes are offered through BIG Academy.</p>
  <div class="hero-cta"><a class="btn" href="/programmes/">Explore programmes <span class="arr" aria-hidden="true">&rarr;</span></a><a class="btn btn--ghost" href="$($Site.bachelors)" rel="noopener">Visit BIG Academy</a></div>
</div></section>
$(Cta-Band "Let's talk about your next step" "Our advisors are happy to answer any question about studying with BIGNxt.")
"@
Page "/about/" "About BIGNxt | Online Degrees for Working Professionals" "BIGNxt connects working professionals with world-class universities through flexible online MBA, master's and doctoral programmes. Part of BIG Education." $aboutBody "about" @((Org-Schema), (@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsA)))

# ================================================================== CONTACT
$crumbsC = @(@{name="Home";url="/"}, @{name="Contact"})
$offHtml = ($Offices | ForEach-Object { "<div class=`"office reveal`"><span class=`"role`">$(Esc $_.role)</span><h3>$(Esc $_.city)</h3><address>$(Esc $_.addr)</address><a href=`"tel:$($_.tel -replace '\s','')`">$(Esc $_.tel)</a></div>" }) -join ""
$contactBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsC)<span class="eyebrow">Contact</span>
  <h1>We are here to <em class="next">help</em></h1>
  <p class="lede">Ask about programmes, entry requirements, scholarships or payment options. An admissions advisor will reply.</p>
</div></section>
<section class="section--tight"><div class="container"><div class="contact-split">
  <div>
    <h2>Talk to us your way</h2>
    <div class="contact-ways">
      <a class="way" href="https://wa.me/$($Site.whatsapp)" rel="noopener"><span class="ic">$($Icons.wa -replace '<svg ','<svg fill="currentColor" ')</span><span><b>WhatsApp</b><small>$(Esc $Site.phone)</small></span></a>
      <a class="way" href="tel:$($Site.phone -replace '\s','')"><span class="ic">$($Icons.phone)</span><span><b>Call</b><small>$(Esc $Site.phone)</small></span></a>
      <a class="way" href="mailto:$($Site.email)"><span class="ic">$($Icons.mail)</span><span><b>Email</b><small>$(Esc $Site.email)</small></span></a>
    </div>
  </div>
  $(Lead-Form "Send us your question" "We will get back to you as soon as we can." "" "contact-form" "Send enquiry")
</div></div></section>
<section class="section section--paper2"><div class="container"><div class="sec-head"><span class="eyebrow">Our offices</span><h2>Find an advisor near you</h2></div><div class="office-grid">$offHtml</div></div></section>
"@
$contactSchema = @{ "@context" = "https://schema.org"; "@type" = "ContactPage"; name = "Contact BIGNxt"; url = "$($Site.baseUrl)/contact/" }
Page "/contact/" "Contact BIGNxt | Speak to an Admissions Advisor" "Contact BIGNxt admissions by WhatsApp, phone or email, or visit an office in Sharjah, Riyadh, Jeddah, Kuwait, Muscat or London." $contactBody "contact" @($contactSchema, (@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsC)))

# ================================================================== APPLY
$crumbsAp = @(@{name="Home";url="/"}, @{name="Apply"})
$applyBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsAp)<span class="eyebrow">Apply</span>
  <h1>Start your application. Your <em class="next">next</em> starts now.</h1>
  <p class="lede">Tell us about yourself and the programme you are considering. An admissions advisor will guide you through documents, interview and your offer letter.</p>
</div></section>
<section class="section--tight"><div class="container"><div class="contact-split">
  <div>
    <h2>Have these ready</h2>
    <ul class="audience"><li>Your CV or résumé</li><li>Passport bio page</li><li>Degree certificate and transcripts</li><li>A short statement of purpose (length depends on the programme)</li><li>Proof of English proficiency, if your prior study was not in English</li></ul>
    <div class="notice" style="margin-top:24px"><h3>Applications close on $(Esc $Site.applyBy)</h3><p>For programmes with admissions open. Euclea programmes are currently closed: register your interest for the next intake.</p></div>
  </div>
  $(Lead-Form "Start your application" "Takes about a minute. No payment is needed at this stage." "" "apply-form" "Submit enquiry")
</div></div></section>
"@
Page "/apply/" "Apply to BIGNxt | Online MBA, Master's or DBA" "Start your application for an online MBA, master's or DBA with BIGNxt. Tell us about your goals and an admissions advisor will guide you." $applyBody "" @(@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsAp))

# ================================================================== INSIGHTS
$crumbsI = @(@{name="Home";url="/"}, @{name="Insights"})
$insBody = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbsI)<span class="eyebrow">Insights</span>
  <h1>Guides for choosing your <em class="next">next</em> programme</h1>
  <p class="lede">Practical advice on MBAs, doctorates and AI and data degrees for working professionals.</p>
</div></section>
<section class="section--tight"><div class="container"><div class="post-grid">$postHtml</div></div></section>
$(Cta-Band "Want advice tailored to you?" "An advisor can help you compare programmes for your background and goals.")
"@
Page "/insights/" "Insights: Guides to Online MBA, DBA and AI Degrees | BIGNxt" "Guides for working professionals choosing an online MBA, DBA or AI and data science master's degree." $insBody "insights" @(@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbsI))

foreach ($po in $Posts) {
  $crumbs = @(@{name="Home";url="/"}, @{name="Insights";url="/insights/"}, @{name=$po.title})
  $secs = ($po.sections | ForEach-Object { "<h2>$(Esc $_.h)</h2>" + (($_.p | ForEach-Object { "<p>$(Esc $_)</p>" }) -join "") }) -join ""
  $body = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container">
  $(Crumbs $crumbs)<span class="eyebrow">$(Esc $po.tag)</span>
  <h1 style="max-width:16em">$(Esc $po.title)</h1>
  <p class="meta-line"><time datetime="$($po.date)">$(Fmt-Date $po.date)</time> &middot; $(Esc $po.read)</p>
</div></section>
<section class="section--tight"><div class="container"><article class="prose">
  <p style="font-size:1.25rem">$(Esc $po.intro)</p>
  $secs
  <p>$(Esc $po.closing)</p>
  <p><a class="btn" href="$($po.link)">$(Esc $po.linkText) <span class="arr" aria-hidden="true">&rarr;</span></a></p>
</article></div></section>
$(Cta-Band "Questions about your options?" "Speak to an admissions advisor for a personal shortlist.")
"@
  $art = @{ "@context" = "https://schema.org"; "@type" = "Article"; headline = $po.title; description = $po.desc; datePublished = $po.date; dateModified = $po.date; author = @{ "@type" = "Organization"; name = "BIGNxt" }; publisher = @{ "@type" = "Organization"; name = "BIGNxt" }; mainEntityOfPage = "$($Site.baseUrl)/insights/$($po.slug)/" }
  Page "/insights/$($po.slug)/" "$($po.title) | BIGNxt" $po.desc $body "insights" @($art, (@{ "@context" = "https://schema.org" } + (Crumb-Schema $crumbs)))
}

# ================================================================== LEGAL (text reused from the current site)
function Legal-Html($file, $title) {
  $lines = [System.IO.File]::ReadAllLines((Join-Path $Root "data\legal\$file"), $utf8)
  $o = New-Object System.Text.StringBuilder; $first = $true
  foreach ($raw in $lines) {
    $l = [System.Net.WebUtility]::HtmlDecode($raw).Trim()
    if (-not $l -or $l -eq "Tagline" -or $l -eq $title) { continue }
    if ($l.EndsWith(":") -and $l.Length -lt 90) { [void]$o.Append("<h2>$(Esc $l.TrimEnd(':'))</h2>`n") }
    elseif ($l.Length -lt 50 -and $l -notmatch '[\.;,:!\?]$' -and $l -notmatch '^\(') { [void]$o.Append("<h3>$(Esc $l)</h3>`n") }
    else { [void]$o.Append("<p>$(Esc $l)</p>`n") }
  }
  return $o.ToString()
}
$legal = @(
  @{ path="/privacy-policy/"; file="privacy-policy.txt"; title="Privacy Policy"; desc="How BIGNxt collects, uses, stores and protects your personal data, and the privacy rights you have when you use our website and services." },
  @{ path="/terms-and-conditions/"; file="terms-and-conditions.txt"; title="Terms and Conditions"; desc="The terms and conditions that apply when you use the BIGNxt website and services, including prohibited uses, liability and dispute resolution." },
  @{ path="/refund-policy/"; file="refund-policy.txt"; title="Refund Policy"; desc="The BIGNxt refund and withdrawal policy for students: refund window, instalments, non-refundable fees and how to submit a withdrawal request." }
)
foreach ($lg in $legal) {
  $crumbs = @(@{name="Home";url="/"}, @{name=$lg.title})
  $body = @"
<section class="page-hero"><div class="container">$(Crumbs $crumbs)<h1 style="font-size:clamp(2.2rem,5vw,3.4rem)">$(Esc $lg.title)</h1></div></section>
<section class="section--tight"><div class="container"><article class="prose legal">$(Legal-Html $lg.file $lg.title)</article></div></section>
"@
  Page $lg.path "$($lg.title) | BIGNxt" $lg.desc $body "" @() ""
  # legal pages are indexable but low priority
}

# ================================================================== 404
$nf = @"
<section class="page-hero"><div class="xmark" aria-hidden="true"></div><div class="container"><span class="eyebrow">Error 404</span><h1>This page took a <em class="next">different</em> path</h1><p class="lede">The page you are looking for has moved or does not exist. Try one of these instead.</p>
<div class="hero-cta"><a class="btn" href="/programmes/">Browse programmes</a><a class="btn btn--ghost" href="/">Go to the home page</a><a class="btn btn--ghost" href="/contact/">Contact us</a></div></div></section>
"@
Page "/404-page/" "Page not found | BIGNxt" "The page you are looking for has moved or does not exist. Browse BIGNxt programmes or contact an admissions advisor." $nf "" @() "" -noindex
Move-Item (Join-Path $Out "404-page\index.html") (Join-Path $Out "404.html") -Force
Remove-Item (Join-Path $Out "404-page") -Recurse -Force

# ================================================================== sitemap, robots, redirects
$sm = New-Object System.Text.StringBuilder
[void]$sm.Append("<?xml version=`"1.0`" encoding=`"UTF-8`"?>`n<urlset xmlns=`"http://www.sitemaps.org/schemas/sitemap/0.9`">`n")
foreach ($e in ($script:Sitemap | Sort-Object { $_.loc })) { [void]$sm.Append("  <url><loc>$($e.loc)</loc><lastmod>$Today</lastmod><priority>$($e.pri)</priority></url>`n") }
[void]$sm.Append("</urlset>`n")
Save "sitemap.xml" $sm.ToString()
Save "robots.txt" "User-agent: *`nAllow: /`nDisallow: /404.html`n`nSitemap: $($Site.baseUrl)/sitemap.xml`n"

# 301 map from the old WordPress URLs (Netlify / Cloudflare Pages `_redirects` format, plus Apache .htaccess)
$old = @(
  @("/about-us/","/about/"), @("/contact-us/","/contact/"), @("/application-form/","/apply/"), @("/blogs/","/insights/"),
  @("/partner-with-us/","/contact/"), @("/career-services/","/about/"), @("/disclaimer/","/terms-and-conditions/"), @("/intellectual-property-rights/","/terms-and-conditions/"),
  @("/unlock-your-future-with-an-online-mba-from-big-nxt/","/insights/how-to-choose-an-online-mba/"),
  @("/upgrade-your-future-with-an-online-msc-in-computing-from-big-nxt/","/insights/online-msc-data-science-ai-computing/"),
  @("/empowering-the-leaders-of-tomorrow-online-dba-with-big-nxt/","/insights/dba-or-phd-for-executives/")
)
foreach ($p in $Progs) { $old += ,@("/bignxt-programme/$($p.slug)/", (ProgUrl $p)) }
foreach ($u in $Unis.Values) { $oldSlug = if ($u.key -eq "eug") { "european-global-institute-of-innovation-technology" } else { $u.slug }; $old += ,@("/university/$oldSlug/", (UniUrl $u)) }
Save "_redirects" ((($old | ForEach-Object { "$($_[0])  $($_[1])  301" }) -join "`n") + "`n")
Save ".htaccess" ("RewriteEngine On`n" + (($old | ForEach-Object { "RewriteRule ^$($_[0].Trim('/'))/?$ $($_[1]) [R=301,L]" }) -join "`n") + "`nErrorDocument 404 /404.html`n")

# ================================================================== social share image (1200x630)
try {
  $bmp = New-Object System.Drawing.Bitmap 1200, 630
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = "AntiAlias"; $g.TextRenderingHint = "AntiAliasGridFit"
  $g.Clear([System.Drawing.ColorTranslator]::FromHtml("#001A45"))
  $navy = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 0, 47, 118))
  $red = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(235, 232, 0, 15))
  $g.TranslateTransform(930, 300); $g.RotateTransform(38); $g.FillRectangle($navy, -85, -520, 170, 1040); $g.ResetTransform()
  $g.TranslateTransform(930, 300); $g.RotateTransform(-38); $g.FillRectangle($red, -85, -520, 170, 1040); $g.ResetTransform()
  $white = [System.Drawing.Brushes]::White
  $gold = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml("#F4B73F"))
  $fBig = New-Object System.Drawing.Font("Georgia", 92, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
  $fIt = New-Object System.Drawing.Font("Georgia", 92, [System.Drawing.FontStyle]::Italic, [System.Drawing.GraphicsUnit]::Pixel)
  $fSm = New-Object System.Drawing.Font("Segoe UI", 30, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
  $fBr = New-Object System.Drawing.Font("Segoe UI", 40, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
  $g.DrawString("BIGNxt", $fBr, $white, 70, 70)
  $g.DrawString("Your", $fBig, $white, 66, 190)
  $w = $g.MeasureString("Your ", $fBig).Width - 22
  $g.DrawString("next", $fIt, $gold, 66 + $w, 190)
  $g.DrawString("starts now.", $fBig, $white, 66, 300)
  $g.DrawString("Online MBA, Master's and DBA from leading universities", $fSm, $white, 70, 500)
  $g.Dispose(); $bmp.Save((Join-Path $Out "assets\img\og-default.png"), [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
} catch { Write-Warning "OG image skipped: $($_.Exception.Message)" }

$n = (Get-ChildItem $Out -Recurse -Filter *.html).Count
Write-Host "Built $n HTML pages -> $Out"
