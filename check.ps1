# Post-build QA: broken internal links/assets, one H1 per page, title/description lengths, JSON-LD validity.
$ErrorActionPreference = "Stop"
$Out = Join-Path (Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)) "BIGNxt-website"
$utf8 = New-Object System.Text.UTF8Encoding($false)
$pages = Get-ChildItem $Out -Recurse -Filter *.html
$bad = 0; $titles = @{}
foreach ($f in $pages) {
  $rel = $f.FullName.Substring($Out.Length)
  $h = [System.IO.File]::ReadAllText($f.FullName, $utf8)
  $h1 = ([regex]::Matches($h, "<h1[ >]")).Count
  $t = [regex]::Match($h, "<title>(.*?)</title>").Groups[1].Value
  $d = [regex]::Match($h, 'name="description" content="(.*?)"').Groups[1].Value
  $issues = @()
  if ($h1 -ne 1) { $issues += "h1 count = $h1" }
  if ($t.Length -gt 70) { $issues += "title long ($($t.Length))" }
  if ($d.Length -lt 70 -or $d.Length -gt 175) { $issues += "description length $($d.Length)" }
  if ($titles.ContainsKey($t)) { $issues += "duplicate title with $($titles[$t])" } else { $titles[$t] = $rel }
  foreach ($m in [regex]::Matches($h, '<script type="application/ld\+json">(.*?)</script>')) {
    try { $null = $m.Groups[1].Value | ConvertFrom-Json } catch { $issues += "bad JSON-LD" }
  }
  foreach ($m in [regex]::Matches($h, '(?:href|src)="(/[^"#?]*)')) {
    $u = $m.Groups[1].Value
    if ($u -eq "/") { continue }
    $p = Join-Path $Out ($u.TrimStart("/") -replace "/", "\")
    if (-not (Test-Path $p)) { $issues += "missing: $u" }
    elseif ((Test-Path $p -PathType Container) -and -not (Test-Path (Join-Path $p "index.html"))) { $issues += "no index: $u" }
  }
  foreach ($m in [regex]::Matches($h, '<img [^>]*>')) { if ($m.Value -notmatch ' alt="') { $issues += "img without alt" } }
  if ($issues.Count) { $bad++; Write-Host ("{0}`n   - {1}" -f $rel, (($issues | Select-Object -Unique) -join "`n   - ")) -ForegroundColor Yellow }
}
Write-Host ("Checked {0} pages, {1} with issues." -f $pages.Count, $bad)
