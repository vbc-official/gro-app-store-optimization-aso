#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="339"
SKILL_SLUG="gro-app-store-optimization-aso"
REPO_URL="https://github.com/vbc-official/gro-app-store-optimization-aso.git"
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
  printf '  - %s: %s\n' "Current Store Metadata" "iOS Title (30 chars), Subtitle (30 chars), Keyword Field (100 chars), or Google Play Title/Short/Long Description."
  printf '  - %s: %s\n' "Keyword & Competitor Data" "Target search terms with volume, difficulty, and current app ranking positions."
  printf '  - %s: %s\n' "Store Conversion Funnel" "Impressions -> Product Page Views -> Installs CVR, segmented by Search vs. Browse vs. Paid."
  printf '  - %s: %s\n' "Ratings & Review Breakdown" "Current average rating, review volume, and top 5 recurring 1-star/2-star complaints."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Prioritized ASO keyword matrix with search volume and difficulty scores."
  printf '%s\n' "2. [ ] Updated iOS and Google Play metadata copy respecting exact character limits."
  printf '%s\n' "3. [ ] Screenshot #1-#5 storyboard with headline copy and visual hierarchy."
  printf '%s\n' "4. [ ] In-app rating trigger spec and PPO/Google Play A/B test plan."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Build and Prioritize the Keyword Matrix"
  printf '   - %s\n' "Collect 40-80 high-intent keywords from competitor metadata, store autocomplete, and Apple Search Ads data."
  printf '   - %s\n' "Score keywords by Relevance x Search Volume / Competition Difficulty, prioritizing achievable top-10 rankings first."
  printf '%s\n' "2. Optimize Platform-Specific Metadata"
  printf '   - %s\n' "iOS: Place highest-weight keywords in Title (30 chars) and Subtitle (30 chars); use comma-separated, space-free terms in the 100-char Keyword Field with zero duplicates."
  printf '   - %s\n' "Google Play: Place core keywords naturally in Title (30 chars), Short Description (80 chars), and maintain 2-3% keyword density in the Long Description."
  printf '%s\n' "3. Redesign First-3-Screenshot Visual Story"
  printf '   - %s\n' "Design the first 3 portrait screenshots (visible in search results) as a cohesive value-prop sequence: Core Outcome -> Key Workflow -> Social Proof/Trust."
  printf '   - %s\n' "Use large, high-contrast 4-6 word benefit captions readable at thumbnail size without zooming."
  printf '%s\n' "4. Implement Smart In-App Rating Prompts"
  printf '   - %s\n' "Trigger native SKStoreReviewController / Google Play In-App Review API only after a user completes a positive core action (e.g., 2nd successful session or completed task)."
  printf '   - %s\n' "Reply publicly to recent negative reviews within 48 hours and route bug reports to support before prompting."
  printf '%s\n' "5. Run Store Listing Experiments"
  printf '   - %s\n' "Use Apple Product Page Optimization (PPO) and Google Play Store Listing Experiments to A/B test icon and screenshot #1-#3."
  printf '   - %s\n' "Align Custom Product Pages (CPPs) to paid ad angles so paid clickers see matching visuals."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "iOS Metadata Limits: Title <= 30 chars, Subtitle <= 30 chars, Keywords <= 100 chars (no spaces after commas)."
  printf '  * %s\n' "Google Play Limits: Title <= 30 chars, Short Description <= 80 chars, Long Description <= 4,000 chars."
  printf '  * %s\n' "Rating Floor: Aim for >= 4.4 stars; dropping below 4.0 typically cuts store conversion by 30-50%."
    ;;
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
