#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
