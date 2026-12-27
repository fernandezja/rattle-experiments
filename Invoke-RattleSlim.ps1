[CmdletBinding()]
param(
    [Parameter(Mandatory, Position = 0)]
    [ValidateNotNullOrEmpty()]
    [string]$RelativeFolder,

    [Parameter(Position = 1)]
    [string]$SourceFile = ''
)

$ErrorActionPreference = 'Stop'
$image = 'ghcr.io/nwnuyhs/rattle:slim'
$repositoryRoot = (Get-Location).Path

$projectFolder = [System.IO.Path]::GetFullPath(
    (Join-Path $repositoryRoot $RelativeFolder)
)

if (-not (Test-Path -LiteralPath $projectFolder -PathType Container)) {
    throw "Project folder not found: $projectFolder"
}

if ([string]::IsNullOrWhiteSpace($SourceFile)) {
    $sourceFiles = @(Get-ChildItem -LiteralPath $projectFolder -File -Filter '*.rs')

    if ($sourceFiles.Count -eq 0) {
        $sourceFiles = @(Get-ChildItem -LiteralPath $projectFolder -File -Filter '*.rt')
    }

    if ($sourceFiles.Count -ne 1) {
        throw "Expected exactly one .rs or .rt source file. Found: $($sourceFiles.Count). Pass the file name as the second parameter."
    }

    $SourceFile = $sourceFiles[0].Name
}

$sourcePath = Join-Path $projectFolder $SourceFile
if (-not (Test-Path -LiteralPath $sourcePath -PathType Leaf)) {
    throw "Source file not found: $sourcePath"
}

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    throw 'Docker CLI was not found. Make sure Docker Desktop is installed and running.'
}

Write-Host "Running $SourceFile with $image..." -ForegroundColor Cyan
Write-Host 'Starting container. Please wait...' -ForegroundColor DarkGray

& docker run --rm --network none `
    --volume "${projectFolder}:/src" `
    --workdir /src `
    $image `
    rattle-run $SourceFile

if ($LASTEXITCODE -ne 0) {
    throw "rattle-run failed with exit code $LASTEXITCODE"
}

Write-Host 'Rattle finished successfully.' -ForegroundColor Green
