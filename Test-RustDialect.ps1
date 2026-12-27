[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$RelativeFolder = '01-hello-starwars-force-greeting'
)
$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot $RelativeFolder)).ProviderPath
foreach ($file in 'src/main.rs', 'src/tests.rs') {
    if (-not (Test-Path -LiteralPath (Join-Path $project $file) -PathType Leaf)) {
        throw "Missing $file in $project"
    }
}
Write-Host 'Running compatibility tests with Rust in Docker...' -ForegroundColor Cyan
& docker run --rm --network none --volume "${project}:/work:ro" --workdir /work `
    rust:1-bookworm sh -ec 'rustc --edition=2021 --test src/main.rs -o /tmp/greeting_tests && /tmp/greeting_tests'
exit $LASTEXITCODE
