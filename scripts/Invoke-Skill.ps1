<#
.SYNOPSIS
PowerShell runner for standalone skill repository str-pricing-strategy-van-westendorp.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/str-pricing-strategy-van-westendorp'
)

$ErrorActionPreference = 'Stop'
$SkillId = '385'
$SkillSlug = 'str-pricing-strategy-van-westendorp'
$RepoUrl = 'https://github.com/vbc-official/str-pricing-strategy-van-westendorp.git'

$RequiredInputs = @(
    @{ Field = 'Target Buyer Segments'; Detail = '2-3 distinct customer personas with differing budgets and feature needs.' },
    @{ Field = 'Value Metric Candidates'; Detail = 'Measurable units of consumption or outcomes (e.g., active seats, API calls, locations).' },
    @{ Field = 'Survey Sample'; Detail = '30-50+ qualified target buyers per segment for Van Westendorp analysis.' },
    @{ Field = 'Unit Cost Floor'; Detail = 'Variable COGS per user/unit to ensure every tier maintains target gross margin.' }
)
$Checklist = @(
    'Van Westendorp survey instrument and cumulative price sensitivity curve summary',
    'Acceptable price range (PMC-PME) and Optimal Price Point (OPP) report',
    '3-tier Good-Better-Best packaging matrix with feature fences and gross margin check',
    'Pricing rollout and legacy customer communication plan'
)

$WorkflowSteps = @(
    @{ Step = 'Select the Core Value Metric'; Actions = @('Evaluate candidate value metrics against three criteria: easy to understand, scales with customer value, and predictable.', 'Ensure variable COGS (such as AI tokens or infrastructure) is covered with healthy margin at all usage levels.') },
    @{ Step = 'Run Van Westendorp Price Sensitivity Survey'; Actions = @('Ask respondents four standard questions: Too Cheap (quality doubt), Bargain (great value), Expensive (stretch), Too Expensive (walk away).', 'Plot cumulative distributions to identify the Point of Marginal Cheapness (PMC), Point of Marginal Expensiveness (PME), and Optimal Price Point (OPP).') },
    @{ Step = 'Conduct Feature-Value (MaxDiff) Triage'; Actions = @('Identify ''table stakes'' features (include in all tiers), ''differentiators'' (gate in Pro/Growth), and ''enterprise add-ons'' (SSO, audit logs, SLA).', 'Avoid gating core activation features that block users from experiencing value.') },
    @{ Step = 'Architect 3-Tier Good-Better-Best Packaging'; Actions = @('Anchor the middle ''Best Value'' tier near the Optimal Price Point and set the Enterprise/Pro tier 2.5x-4x higher.', 'Include an annual billing incentive (e.g., 15-20% discount or 2 months free) to pull cash forward and reduce churn.') },
    @{ Step = 'Plan Rollout and Grandfathering Policy'; Actions = @('Test new pricing on incoming cohorts for 30-60 days before touching existing customer contracts.', 'Draft clear upgrade communication giving legacy customers advance notice or a loyalty lock-in window.') }
)
$Rules = @(
    'Acceptable Price Range = [Point of Marginal Cheapness (PMC), Point of Marginal Expensiveness (PME)].',
    'Optimal Price Point (OPP) = Intersection of ''Too Cheap'' and ''Too Expensive'' cumulative curves.',
    'Minimum Tier Price >= Unit Variable COGS / (1 - Target Gross Margin %).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Pricing Research Using Van Westendorp and Willingness-to-Pay Tiers'
            Category = 'Startup, SaaS & Business Finance'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
