#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="385"
SKILL_SLUG="str-pricing-strategy-van-westendorp"
REPO_URL="https://github.com/vbc-official/str-pricing-strategy-van-westendorp.git"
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
  printf '  - %s: %s\n' "Target Buyer Segments" "2-3 distinct customer personas with differing budgets and feature needs."
  printf '  - %s: %s\n' "Value Metric Candidates" "Measurable units of consumption or outcomes (e.g., active seats, API calls, locations)."
  printf '  - %s: %s\n' "Survey Sample" "30-50+ qualified target buyers per segment for Van Westendorp analysis."
  printf '  - %s: %s\n' "Unit Cost Floor" "Variable COGS per user/unit to ensure every tier maintains target gross margin."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Van Westendorp survey instrument and cumulative price sensitivity curve summary"
  printf '%s\n' "2. [ ] Acceptable price range (PMC-PME) and Optimal Price Point (OPP) report"
  printf '%s\n' "3. [ ] 3-tier Good-Better-Best packaging matrix with feature fences and gross margin check"
  printf '%s\n' "4. [ ] Pricing rollout and legacy customer communication plan"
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
