#!/usr/bin/env python3
"""Python runner and input validator for str-pricing-strategy-van-westendorp."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "385",
  "slug": "str-pricing-strategy-van-westendorp",
  "title": "Pricing Research Using Van Westendorp and Willingness-to-Pay Tiers",
  "description": "Conducts structured willingness-to-pay research using the Van Westendorp Price Sensitivity Meter and designs Good-Better-Best packaging tiers anchored to value metrics.",
  "category": "Startup, SaaS & Business Finance",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Target Buyer Segments",
      "detail": "2-3 distinct customer personas with differing budgets and feature needs."
    },
    {
      "field": "Value Metric Candidates",
      "detail": "Measurable units of consumption or outcomes (e.g., active seats, API calls, locations)."
    },
    {
      "field": "Survey Sample",
      "detail": "30-50+ qualified target buyers per segment for Van Westendorp analysis."
    },
    {
      "field": "Unit Cost Floor",
      "detail": "Variable COGS per user/unit to ensure every tier maintains target gross margin."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Select the Core Value Metric",
      "actions": [
        "Evaluate candidate value metrics against three criteria: easy to understand, scales with customer value, and predictable.",
        "Ensure variable COGS (such as AI tokens or infrastructure) is covered with healthy margin at all usage levels."
      ]
    },
    {
      "stepTitle": "Run Van Westendorp Price Sensitivity Survey",
      "actions": [
        "Ask respondents four standard questions: Too Cheap (quality doubt), Bargain (great value), Expensive (stretch), Too Expensive (walk away).",
        "Plot cumulative distributions to identify the Point of Marginal Cheapness (PMC), Point of Marginal Expensiveness (PME), and Optimal Price Point (OPP)."
      ]
    },
    {
      "stepTitle": "Conduct Feature-Value (MaxDiff) Triage",
      "actions": [
        "Identify 'table stakes' features (include in all tiers), 'differentiators' (gate in Pro/Growth), and 'enterprise add-ons' (SSO, audit logs, SLA).",
        "Avoid gating core activation features that block users from experiencing value."
      ]
    },
    {
      "stepTitle": "Architect 3-Tier Good-Better-Best Packaging",
      "actions": [
        "Anchor the middle 'Best Value' tier near the Optimal Price Point and set the Enterprise/Pro tier 2.5x-4x higher.",
        "Include an annual billing incentive (e.g., 15-20% discount or 2 months free) to pull cash forward and reduce churn."
      ]
    },
    {
      "stepTitle": "Plan Rollout and Grandfathering Policy",
      "actions": [
        "Test new pricing on incoming cohorts for 30-60 days before touching existing customer contracts.",
        "Draft clear upgrade communication giving legacy customers advance notice or a loyalty lock-in window."
      ]
    }
  ],
  "rules": [
    "Acceptable Price Range = [Point of Marginal Cheapness (PMC), Point of Marginal Expensiveness (PME)].",
    "Optimal Price Point (OPP) = Intersection of 'Too Cheap' and 'Too Expensive' cumulative curves.",
    "Minimum Tier Price >= Unit Variable COGS / (1 - Target Gross Margin %)."
  ],
  "pitfalls": [
    "Pricing based on cost-plus math instead of customer willingness to pay, leaving 50%+ margin on the table.",
    "Creating 5+ confusing tiers with arbitrary limits that stall self-serve checkout.",
    "Surveying non-buyers or friends whose price sensitivity does not match actual budget holders."
  ],
  "checklist": [
    "Van Westendorp survey instrument and cumulative price sensitivity curve summary",
    "Acceptable price range (PMC-PME) and Optimal Price Point (OPP) report",
    "3-tier Good-Better-Best packaging matrix with feature fences and gross margin check",
    "Pricing rollout and legacy customer communication plan"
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
