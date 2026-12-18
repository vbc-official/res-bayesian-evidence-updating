#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="455"
SKILL_SLUG="res-bayesian-evidence-updating"
REPO_URL="https://github.com/vbc-official/res-bayesian-evidence-updating.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Hypothesis Pair" "Clear statement of Hypothesis H (true) and its mutually exclusive alternative ~H (false)."
  printf '  - %s: %s\n' "Prior Probability P(H)" "Initial base-rate probability (0-100%) grounded in historical reference classes."
  printf '  - %s: %s\n' "New Evidence E" "Observed signal, test result, customer behavior, or data point to evaluate."
  printf '  - %s: %s\n' "Conditional Likelihoods" "Estimated P(E|H) (true positive rate) and P(E|~H) (false positive rate)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Explicit hypothesis definitions (H vs. ~H) with reference-class prior."
  printf '%s\n' "2. [ ] Likelihood ratio table documenting P(E|H), P(E|~H), and LR."
  printf '%s\n' "3. [ ] Step-by-step posterior probability calculation with sensitivity range."
  printf '%s\n' "4. [ ] Recommended high-LR follow-up test to resolve remaining uncertainty."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
