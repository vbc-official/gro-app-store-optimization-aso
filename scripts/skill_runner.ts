import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
