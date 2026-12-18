#!/usr/bin/env python3
"""Python runner and input validator for res-bayesian-evidence-updating."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "455",
  "slug": "res-bayesian-evidence-updating",
  "title": "Updating Beliefs Proportionally Using Bayesian Base Rates and Evidence",
  "description": "Applies Bayes' theorem, prior base rates, and likelihood ratios to update probability estimates proportionally as new evidence arrives, avoiding overreaction and base-rate neglect.",
  "category": "Research, Learning & Critical Thinking",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Hypothesis Pair",
      "detail": "Clear statement of Hypothesis H (true) and its mutually exclusive alternative ~H (false)."
    },
    {
      "field": "Prior Probability P(H)",
      "detail": "Initial base-rate probability (0-100%) grounded in historical reference classes."
    },
    {
      "field": "New Evidence E",
      "detail": "Observed signal, test result, customer behavior, or data point to evaluate."
    },
    {
      "field": "Conditional Likelihoods",
      "detail": "Estimated P(E|H) (true positive rate) and P(E|~H) (false positive rate)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Frame Mutually Exclusive Hypotheses",
      "actions": [
        "Define Hypothesis H and its complement ~H cleanly so probabilities sum to 100%.",
        "Avoid vague statements; specify measurable conditions and timeframes."
      ]
    },
    {
      "stepTitle": "Establish the Prior from Base Rates",
      "actions": [
        "Identify the closest empirical reference class to set the prior P(H) and prior odds O(H) = P(H) / (1 - P(H)).",
        "Document why the prior is set at that level before looking at the new evidence."
      ]
    },
    {
      "stepTitle": "Evaluate Diagnosticity (Likelihood Ratio)",
      "actions": [
        "Estimate P(E|H): probability of seeing this evidence if H is true.",
        "Estimate P(E|~H): probability of seeing this evidence if H is false, then compute LR = P(E|H) / P(E|~H)."
      ]
    },
    {
      "stepTitle": "Compute Posterior Odds and Probability",
      "actions": [
        "Multiply Prior Odds by the Likelihood Ratio: Posterior Odds = Prior Odds x LR.",
        "Convert back to probability: P(H|E) = Posterior Odds / (1 + Posterior Odds)."
      ]
    },
    {
      "stepTitle": "Sensitivity Check and Next-Evidence Plan",
      "actions": [
        "Test how the posterior changes across plausible low/high bounds of P(E|~H).",
        "Identify the highest-LR next test or observation that could decisively separate H from ~H."
      ]
    }
  ],
  "rules": [
    "Bayes Odds Form: Posterior Odds = Prior Odds x (P(E|H) / P(E|~H)).",
    "Diagnosticity Threshold: Evidence with Likelihood Ratio between 0.8 and 1.25 is weak noise and should barely move beliefs.",
    "Double-Counting Ban: Never apply the same underlying evidence twice through correlated metrics."
  ],
  "pitfalls": [
    "Base-rate neglect: jumping to 90% confidence from a noisy signal when the prior base rate is 1%.",
    "Evaluating P(E|H) without asking P(E|~H) (e.g., forgetting how often false positives occur).",
    "Treating extreme certainty (0% or 100%) as valid, which makes future Bayesian updating mathematically impossible."
  ],
  "checklist": [
    "Explicit hypothesis definitions (H vs. ~H) with reference-class prior.",
    "Likelihood ratio table documenting P(E|H), P(E|~H), and LR.",
    "Step-by-step posterior probability calculation with sensitivity range.",
    "Recommended high-LR follow-up test to resolve remaining uncertainty."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
