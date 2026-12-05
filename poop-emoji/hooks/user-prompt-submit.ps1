#requires -Version 7.0
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$skillPath = Join-Path $PSScriptRoot '../skills/poop-emoji/SKILL.md'
$skillText = Get-Content -LiteralPath $skillPath -Raw -Encoding UTF8
$instructions = [regex]::Replace($skillText, '\A---\r?\n[\s\S]*?\r?\n---\r?\n', '').Trim()
if ([string]::IsNullOrWhiteSpace($instructions)) {
    throw 'The packaged poop-emoji skill has no instructions.'
}

$result = @{
    hookSpecificOutput = @{
        hookEventName = 'UserPromptSubmit'
        additionalContext = $instructions
    }
}
$result | ConvertTo-Json -Depth 4 -Compress
