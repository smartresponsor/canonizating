# Copyright (c) 2026 Oleksandr Tishchenko / Marketing America Corp
param(
  [Parameter(Mandatory=$false)][string]$RepoRoot = (Get-Location).Path
)

$ErrorActionPreference = "Stop"

$root = (Resolve-Path -LiteralPath $RepoRoot).Path
if (-not (Get-Command bash -ErrorAction SilentlyContinue)) {
  throw "bash not found. Install Git for Windows (Git Bash) or provide bash in PATH."
}
$runner = Join-Path $root ".gate/quality/sh/quality-run.sh"
& bash $runner $root
exit $LASTEXITCODE
