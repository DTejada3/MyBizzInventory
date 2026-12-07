# Rebuilds the Tailwind CSS and writes it into ../index.html between <style id="tw"> and </style>.
# Needs Node.js. Run it after adding or changing Tailwind classes in index.html:
#   powershell -ExecutionPolicy Bypass -File build.ps1
# The build tools are installed once in %TEMP%\mybizz-tailwind-tool (never in this folder).
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$tool = Join-Path $env:TEMP 'mybizz-tailwind-tool'
$cli = Join-Path $tool 'node_modules\.bin\tailwindcss.cmd'
$want = '3.4.17'   # the version the Play CDN served when this replaced it
$have = ''
if (Test-Path "$tool\node_modules\tailwindcss\package.json") { $have = (Get-Content "$tool\node_modules\tailwindcss\package.json" -Raw | ConvertFrom-Json).version }
if ($have -ne $want) {
  npm install --prefix $tool --no-audit --no-fund "tailwindcss@$want" autoprefixer@10 postcss@8
  if ($LASTEXITCODE -ne 0) { throw 'npm install failed' }
}
$env:NODE_PATH = Join-Path $tool 'node_modules'
$env:BROWSERSLIST_IGNORE_OLD_DATA = '1'
$out = Join-Path $env:TEMP 'mybizz-tailwind.css'
& $cli -i input.css -o $out --postcss postcss.config.js --minify
if ($LASTEXITCODE -ne 0) { throw 'Tailwind build failed' }

$css = [IO.File]::ReadAllText($out).Trim()
# Apps Script's HtmlService misreads // and /* outside real comments, so keep the licence banner free of a URL.
$css = $css.Replace('| https://tailwindcss.com*/', '| tailwindcss.com */')
if ($css.Contains('//')) { throw 'Built CSS contains //, which Apps Script may misread' }

$page = (Resolve-Path '..\index.html').Path
$html = [IO.File]::ReadAllText($page)
$rx = [regex]'(?s)(<style id="tw">\n).*?(\n</style>)'
if ($rx.Matches($html).Count -ne 1) { throw 'Expected exactly one <style id="tw"> block in index.html' }
$html = $rx.Replace($html, [Text.RegularExpressions.MatchEvaluator] { param($m) $m.Groups[1].Value + $css + $m.Groups[2].Value }, 1)
[IO.File]::WriteAllText($page, $html, (New-Object Text.UTF8Encoding($false)))
Write-Host ("index.html updated: {0:N0} bytes of CSS" -f $css.Length)
