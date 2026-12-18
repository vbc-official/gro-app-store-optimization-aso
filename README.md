# App Store Optimization (ASO) for Keywords, Screenshots, and Ratings (Tối ưu hóa App Store (ASO) cho từ khóa, ảnh chụp màn hình và đánh giá)

> **Category / Danh mục:** Growth, Paid Ads & CRO | **Repository:** `vbc-official/gro-app-store-optimization-aso` | **License:** MIT

- **EN:** Improves iOS App Store and Google Play organic discovery and store-page conversion through keyword metadata optimization, screenshot storytelling, and rating-prompt timing.
- **VI:** **Tối ưu hóa App Store (ASO) cho từ khóa, ảnh chụp màn hình và đánh giá** - Cải thiện khả năng hiển thị tự nhiên và tỷ lệ cài đặt trên iOS App Store và Google Play thông qua tối ưu metadata từ khóa, kể chuyện qua ảnh màn hình và thời điểm xin đánh giá.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **App Store Optimization (ASO) for Keywords, Screenshots, and Ratings** (**Tối ưu hóa App Store (ASO) cho từ khóa, ảnh chụp màn hình và đánh giá**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Mobile app organic installs stagnate or paid UA campaigns suffer from low store-page conversion (< 25-30%).
- Launching a new app or major feature update in competitive App Store / Google Play categories.
- App rating sits below 4.2 stars, depressing both search ranking and paid ad CVR.

**Sample Prompts (EN / VI):**
- *"Use `gro-app-store-optimization-aso` to execute App Store Optimization (ASO) for Keywords, Screenshots, and Ratings for my current project."*
- *"Áp dụng skill `gro-app-store-optimization-aso` (Tối ưu hóa App Store (ASO) cho từ khóa, ảnh chụp màn hình và đánh giá) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for App Store Optimization (ASO) for Keywords, Screenshots, and Ratings."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- ASO has two halves: Visibility (keyword indexing & ranking) and Conversion (icon, screenshots, ratings).
- Do not repeat keywords across iOS Title, Subtitle, and Keyword Field; every duplicate wastes indexing slots.
- Ask for ratings only after a positive user milestone, never on first app open.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Current Store Metadata** | iOS Title (30 chars), Subtitle (30 chars), Keyword Field (100 chars), or Google Play Title/Short/Long Description. |
| **Keyword & Competitor Data** | Target search terms with volume, difficulty, and current app ranking positions. |
| **Store Conversion Funnel** | Impressions -> Product Page Views -> Installs CVR, segmented by Search vs. Browse vs. Paid. |
| **Ratings & Review Breakdown** | Current average rating, review volume, and top 5 recurring 1-star/2-star complaints. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Current Store Metadata": "<iOS Title (30 chars), Subtitle (30 chars), Keywo>",
  "Keyword & Competitor Data": "<Target search terms with volume, difficulty, and>",
  "Store Conversion Funnel": "<Impressions -> Product Page Views -> Installs CV>",
  "Ratings & Review Breakdown": "<Current average rating, review volume, and top 5>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Build and Prioritize the Keyword Matrix
  - Collect 40-80 high-intent keywords from competitor metadata, store autocomplete, and Apple Search Ads data.
  - Score keywords by Relevance x Search Volume / Competition Difficulty, prioritizing achievable top-10 rankings first.

### Step 2: Optimize Platform-Specific Metadata
  - iOS: Place highest-weight keywords in Title (30 chars) and Subtitle (30 chars); use comma-separated, space-free terms in the 100-char Keyword Field with zero duplicates.
  - Google Play: Place core keywords naturally in Title (30 chars), Short Description (80 chars), and maintain 2-3% keyword density in the Long Description.

### Step 3: Redesign First-3-Screenshot Visual Story
  - Design the first 3 portrait screenshots (visible in search results) as a cohesive value-prop sequence: Core Outcome -> Key Workflow -> Social Proof/Trust.
  - Use large, high-contrast 4-6 word benefit captions readable at thumbnail size without zooming.

### Step 4: Implement Smart In-App Rating Prompts
  - Trigger native SKStoreReviewController / Google Play In-App Review API only after a user completes a positive core action (e.g., 2nd successful session or completed task).
  - Reply publicly to recent negative reviews within 48 hours and route bug reports to support before prompting.

### Step 5: Run Store Listing Experiments
  - Use Apple Product Page Optimization (PPO) and Google Play Store Listing Experiments to A/B test icon and screenshot #1-#3.
  - Align Custom Product Pages (CPPs) to paid ad angles so paid clickers see matching visuals.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- iOS Metadata Limits: Title <= 30 chars, Subtitle <= 30 chars, Keywords <= 100 chars (no spaces after commas).
- Google Play Limits: Title <= 30 chars, Short Description <= 80 chars, Long Description <= 4,000 chars.
- Rating Floor: Aim for >= 4.4 stars; dropping below 4.0 typically cuts store conversion by 30-50%.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Repeating the brand name or category words across Title, Subtitle, and iOS Keywords.
- [!] Using raw UI screenshots with tiny unreadable text and zero benefit headlines.
- [!] Triggering the app rating popup on launch day before the user has experienced any value.

### Verification Checklist
- [ ] Prioritized ASO keyword matrix with search volume and difficulty scores.
- [ ] Updated iOS and Google Play metadata copy respecting exact character limits.
- [ ] Screenshot #1-#5 storyboard with headline copy and visual hierarchy.
- [ ] In-app rating trigger spec and PPO/Google Play A/B test plan.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/gro-app-store-optimization-aso.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\gro-app-store-optimization-aso` (Windows) or `~/.gemini/config/plugins/gro-app-store-optimization-aso` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/gro-app-store-optimization-aso/` into `.agents/skills/gro-app-store-optimization-aso` or `.claude/skills/gro-app-store-optimization-aso`.

### Repository Layout / Cấu trúc tệp
```text
gro-app-store-optimization-aso/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/gro-app-store-optimization-aso/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
