# Copyright (c) 2025 Oleksandr Tishchenko / Marketing America Corp
param(
  [string]$Root = ".",
  [string]$Domain = "canon",
  [string]$Dir = ""
)
$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path -Path $Root

$cmd = @("--root", $repoRoot, "--domain", $Domain)
if ($Dir -ne "") { $cmd += @("--dir", $Dir) }

$checker = Join-Path (Split-Path $PSScriptRoot -Parent) "js/doc-name-check.js"
node $checker @cmd
exit $LASTEXITCODE
