#!/usr/bin/env python3
"""Python runner and input validator for gro-app-store-optimization-aso."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "339",
  "slug": "gro-app-store-optimization-aso",
  "title": "App Store Optimization (ASO) for Keywords, Screenshots, and Ratings",
  "description": "Improves iOS App Store and Google Play organic discovery and store-page conversion through keyword metadata optimization, screenshot storytelling, and rating-prompt timing.",
  "category": "Growth, Paid Ads & CRO",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Current Store Metadata",
      "detail": "iOS Title (30 chars), Subtitle (30 chars), Keyword Field (100 chars), or Google Play Title/Short/Long Description."
    },
    {
      "field": "Keyword & Competitor Data",
      "detail": "Target search terms with volume, difficulty, and current app ranking positions."
    },
    {
      "field": "Store Conversion Funnel",
      "detail": "Impressions -> Product Page Views -> Installs CVR, segmented by Search vs. Browse vs. Paid."
    },
    {
      "field": "Ratings & Review Breakdown",
      "detail": "Current average rating, review volume, and top 5 recurring 1-star/2-star complaints."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Build and Prioritize the Keyword Matrix",
      "actions": [
        "Collect 40-80 high-intent keywords from competitor metadata, store autocomplete, and Apple Search Ads data.",
        "Score keywords by Relevance x Search Volume / Competition Difficulty, prioritizing achievable top-10 rankings first."
      ]
    },
    {
      "stepTitle": "Optimize Platform-Specific Metadata",
      "actions": [
        "iOS: Place highest-weight keywords in Title (30 chars) and Subtitle (30 chars); use comma-separated, space-free terms in the 100-char Keyword Field with zero duplicates.",
        "Google Play: Place core keywords naturally in Title (30 chars), Short Description (80 chars), and maintain 2-3% keyword density in the Long Description."
      ]
    },
    {
      "stepTitle": "Redesign First-3-Screenshot Visual Story",
      "actions": [
        "Design the first 3 portrait screenshots (visible in search results) as a cohesive value-prop sequence: Core Outcome -> Key Workflow -> Social Proof/Trust.",
        "Use large, high-contrast 4-6 word benefit captions readable at thumbnail size without zooming."
      ]
    },
    {
      "stepTitle": "Implement Smart In-App Rating Prompts",
      "actions": [
        "Trigger native SKStoreReviewController / Google Play In-App Review API only after a user completes a positive core action (e.g., 2nd successful session or completed task).",
        "Reply publicly to recent negative reviews within 48 hours and route bug reports to support before prompting."
      ]
    },
    {
      "stepTitle": "Run Store Listing Experiments",
      "actions": [
        "Use Apple Product Page Optimization (PPO) and Google Play Store Listing Experiments to A/B test icon and screenshot #1-#3.",
        "Align Custom Product Pages (CPPs) to paid ad angles so paid clickers see matching visuals."
      ]
    }
  ],
  "rules": [
    "iOS Metadata Limits: Title <= 30 chars, Subtitle <= 30 chars, Keywords <= 100 chars (no spaces after commas).",
    "Google Play Limits: Title <= 30 chars, Short Description <= 80 chars, Long Description <= 4,000 chars.",
    "Rating Floor: Aim for >= 4.4 stars; dropping below 4.0 typically cuts store conversion by 30-50%."
  ],
  "pitfalls": [
    "Repeating the brand name or category words across Title, Subtitle, and iOS Keywords.",
    "Using raw UI screenshots with tiny unreadable text and zero benefit headlines.",
    "Triggering the app rating popup on launch day before the user has experienced any value."
  ],
  "checklist": [
    "Prioritized ASO keyword matrix with search volume and difficulty scores.",
    "Updated iOS and Google Play metadata copy respecting exact character limits.",
    "Screenshot #1-#5 storyboard with headline copy and visual hierarchy.",
    "In-app rating trigger spec and PPO/Google Play A/B test plan."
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
