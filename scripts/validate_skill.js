#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
