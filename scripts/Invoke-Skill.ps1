<#
.SYNOPSIS
PowerShell runner for standalone skill repository res-bayesian-evidence-updating.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/res-bayesian-evidence-updating'
)

$ErrorActionPreference = 'Stop'
$SkillId = '455'
$SkillSlug = 'res-bayesian-evidence-updating'
$RepoUrl = 'https://github.com/vbc-official/res-bayesian-evidence-updating.git'

$RequiredInputs = @(
    @{ Field = 'Hypothesis Pair'; Detail = 'Clear statement of Hypothesis H (true) and its mutually exclusive alternative ~H (false).' },
    @{ Field = 'Prior Probability P(H)'; Detail = 'Initial base-rate probability (0-100%) grounded in historical reference classes.' },
    @{ Field = 'New Evidence E'; Detail = 'Observed signal, test result, customer behavior, or data point to evaluate.' },
    @{ Field = 'Conditional Likelihoods'; Detail = 'Estimated P(E|H) (true positive rate) and P(E|~H) (false positive rate).' }
)
$Checklist = @(
    'Explicit hypothesis definitions (H vs. ~H) with reference-class prior.',
    'Likelihood ratio table documenting P(E|H), P(E|~H), and LR.',
    'Step-by-step posterior probability calculation with sensitivity range.',
    'Recommended high-LR follow-up test to resolve remaining uncertainty.'
)

$WorkflowSteps = @(
    @{ Step = 'Frame Mutually Exclusive Hypotheses'; Actions = @('Define Hypothesis H and its complement ~H cleanly so probabilities sum to 100%.', 'Avoid vague statements; specify measurable conditions and timeframes.') },
    @{ Step = 'Establish the Prior from Base Rates'; Actions = @('Identify the closest empirical reference class to set the prior P(H) and prior odds O(H) = P(H) / (1 - P(H)).', 'Document why the prior is set at that level before looking at the new evidence.') },
    @{ Step = 'Evaluate Diagnosticity (Likelihood Ratio)'; Actions = @('Estimate P(E|H): probability of seeing this evidence if H is true.', 'Estimate P(E|~H): probability of seeing this evidence if H is false, then compute LR = P(E|H) / P(E|~H).') },
    @{ Step = 'Compute Posterior Odds and Probability'; Actions = @('Multiply Prior Odds by the Likelihood Ratio: Posterior Odds = Prior Odds x LR.', 'Convert back to probability: P(H|E) = Posterior Odds / (1 + Posterior Odds).') },
    @{ Step = 'Sensitivity Check and Next-Evidence Plan'; Actions = @('Test how the posterior changes across plausible low/high bounds of P(E|~H).', 'Identify the highest-LR next test or observation that could decisively separate H from ~H.') }
)
$Rules = @(
    'Bayes Odds Form: Posterior Odds = Prior Odds x (P(E|H) / P(E|~H)).',
    'Diagnosticity Threshold: Evidence with Likelihood Ratio between 0.8 and 1.25 is weak noise and should barely move beliefs.',
    'Double-Counting Ban: Never apply the same underlying evidence twice through correlated metrics.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Updating Beliefs Proportionally Using Bayesian Base Rates and Evidence'
            Category = 'Research, Learning & Critical Thinking'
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
