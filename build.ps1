[CmdletBinding()]
param([ValidateSet('all','book','workbook')][string]$Mode = 'all')

$ErrorActionPreference = 'Stop'
$compiler = Get-Command latexmk -CommandType Application
$root = $PSScriptRoot
$dist = Join-Path $root 'dist'
$build = Join-Path ([IO.Path]::GetTempPath()) ('epsilon-delta-' + [Guid]::NewGuid().ToString('N'))
$names = [ordered]@{
    main = '高等数学：epsilon-delta基础课讲义.pdf'
    workbook = '[做题本]高等数学：epsilon-delta基础课讲义.pdf'
}
$jobs = switch ($Mode) { 'book' { 'main' }; 'workbook' { 'workbook' }; 'all' { 'main'; 'workbook' } }
[void][IO.Directory]::CreateDirectory($build)
[void][IO.Directory]::CreateDirectory($dist)
Push-Location -LiteralPath $root
try {
    foreach ($job in $jobs) {
        & $compiler.Path '-xelatex' '-interaction=nonstopmode' '-halt-on-error' '-file-line-error' "-outdir=$build" "$job.tex"
        if ($LASTEXITCODE -ne 0) { throw "编译失败：$job。日志：$build" }
        $pdf = Join-Path $build "$job.pdf"
        if ((Get-Item -LiteralPath $pdf).Length -le 0) { throw "PDF 为空：$pdf" }
    }
    foreach ($job in $jobs) {
        $target = Join-Path $dist $names[$job]
        $pending = Join-Path $dist ('.' + [Guid]::NewGuid().ToString('N') + '.tmp')
        [IO.File]::Copy((Join-Path $build "$job.pdf"),$pending)
        if ([IO.File]::Exists($target)) {
            [IO.File]::Replace($pending,$target,($pending + '.previous'))
            [IO.File]::Delete($pending + '.previous')
        } else {
            [IO.File]::Move($pending,$target)
        }
        Write-Output $target
    }
    $hashes = foreach ($name in $names.Values) {
        $path = Join-Path $dist $name
        if (Test-Path -LiteralPath $path) { '{0}  {1}' -f (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant(), $name }
    }
    [IO.File]::WriteAllLines((Join-Path $root 'PDF-SHA256.txt'),[string[]]$hashes,[Text.UTF8Encoding]::new($false))
} finally {
    Pop-Location
}
