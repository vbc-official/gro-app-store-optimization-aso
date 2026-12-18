<#
.SYNOPSIS
PowerShell runner for standalone skill repository gro-app-store-optimization-aso.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/gro-app-store-optimization-aso'
)

$ErrorActionPreference = 'Stop'
$SkillId = '339'
$SkillSlug = 'gro-app-store-optimization-aso'
$RepoUrl = 'https://github.com/vbc-official/gro-app-store-optimization-aso.git'

$RequiredInputs = @(
    @{ Field = 'Current Store Metadata'; Detail = 'iOS Title (30 chars), Subtitle (30 chars), Keyword Field (100 chars), or Google Play Title/Short/Long Description.' },
    @{ Field = 'Keyword & Competitor Data'; Detail = 'Target search terms with volume, difficulty, and current app ranking positions.' },
    @{ Field = 'Store Conversion Funnel'; Detail = 'Impressions -> Product Page Views -> Installs CVR, segmented by Search vs. Browse vs. Paid.' },
    @{ Field = 'Ratings & Review Breakdown'; Detail = 'Current average rating, review volume, and top 5 recurring 1-star/2-star complaints.' }
)
$Checklist = @(
    'Prioritized ASO keyword matrix with search volume and difficulty scores.',
    'Updated iOS and Google Play metadata copy respecting exact character limits.',
    'Screenshot #1-#5 storyboard with headline copy and visual hierarchy.',
    'In-app rating trigger spec and PPO/Google Play A/B test plan.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'App Store Optimization (ASO) for Keywords, Screenshots, and Ratings'
            Category = 'Growth, Paid Ads & CRO'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
