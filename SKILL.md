---
name: str-pricing-strategy-van-westendorp
description: >-
  Use when: Setting initial pricing for a new SaaS, digital product, or consumer offering. Conducts structured willingness-to-pay research using the Van Westendorp Price Sensitivity Meter and designs Good-Better-Best packaging tiers anchored to value metrics. Produces: Van Westendorp survey instrument and cumulative price sensitivity curve summary. | Kích hoạt khi cần: Nghiên cứu định giá bằng Van Westendorp và thiết kế gói theo mức sẵn lòng chi - Thực hiện khảo sát mức độ sẵn lòng chi trả theo mô hình Van Westendorp và xây dựng cấu trúc gói sản phẩm Tốt - Tốt hơn - Tốt nhất gắn chặt với thước đo giá trị..
---

# Pricing Research Using Van Westendorp and Willingness-to-Pay Tiers (Nghiên cứu định giá bằng Van Westendorp và thiết kế gói theo mức sẵn lòng chi)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-pricing-strategy-van-westendorp`
> **VI Summary:** Thực hiện khảo sát mức độ sẵn lòng chi trả theo mô hình Van Westendorp và xây dựng cấu trúc gói sản phẩm Tốt - Tốt hơn - Tốt nhất gắn chặt với thước đo giá trị.

## 1. When to Use / Khi nào kích hoạt
- Setting initial pricing for a new SaaS, digital product, or consumer offering.
- Overhauling legacy underpriced plans or introducing usage-based / tiered packaging.
- Testing price elasticity before rolling out a price increase to existing or new customers.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Align the pricing metric (seats, usage, volume, or % of value) directly with how the customer perceives value.
- Use the four Van Westendorp questions to find the acceptable price range rather than asking 'What would you pay?'.
- Design Good-Better-Best tiers with clear feature fences so high-willingness-to-pay buyers self-select upward.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Target Buyer Segments** | 2-3 distinct customer personas with differing budgets and feature needs. |
| **Value Metric Candidates** | Measurable units of consumption or outcomes (e.g., active seats, API calls, locations). |
| **Survey Sample** | 30-50+ qualified target buyers per segment for Van Westendorp analysis. |
| **Unit Cost Floor** | Variable COGS per user/unit to ensure every tier maintains target gross margin. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
### Step 1: Select the Core Value Metric
  - Evaluate candidate value metrics against three criteria: easy to understand, scales with customer value, and predictable.
  - Ensure variable COGS (such as AI tokens or infrastructure) is covered with healthy margin at all usage levels.

### Step 2: Run Van Westendorp Price Sensitivity Survey
  - Ask respondents four standard questions: Too Cheap (quality doubt), Bargain (great value), Expensive (stretch), Too Expensive (walk away).
  - Plot cumulative distributions to identify the Point of Marginal Cheapness (PMC), Point of Marginal Expensiveness (PME), and Optimal Price Point (OPP).

### Step 3: Conduct Feature-Value (MaxDiff) Triage
  - Identify 'table stakes' features (include in all tiers), 'differentiators' (gate in Pro/Growth), and 'enterprise add-ons' (SSO, audit logs, SLA).
  - Avoid gating core activation features that block users from experiencing value.

### Step 4: Architect 3-Tier Good-Better-Best Packaging
  - Anchor the middle 'Best Value' tier near the Optimal Price Point and set the Enterprise/Pro tier 2.5x-4x higher.
  - Include an annual billing incentive (e.g., 15-20% discount or 2 months free) to pull cash forward and reduce churn.

### Step 5: Plan Rollout and Grandfathering Policy
  - Test new pricing on incoming cohorts for 30-60 days before touching existing customer contracts.
  - Draft clear upgrade communication giving legacy customers advance notice or a loyalty lock-in window.

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Acceptable Price Range = [Point of Marginal Cheapness (PMC), Point of Marginal Expensiveness (PME)].
- Optimal Price Point (OPP) = Intersection of 'Too Cheap' and 'Too Expensive' cumulative curves.
- Minimum Tier Price >= Unit Variable COGS / (1 - Target Gross Margin %).

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Pricing based on cost-plus math instead of customer willingness to pay, leaving 50%+ margin on the table.
- [!] Creating 5+ confusing tiers with arbitrary limits that stall self-serve checkout.
- [!] Surveying non-buyers or friends whose price sensitivity does not match actual budget holders.

### Verification Checklist
- [ ] Van Westendorp survey instrument and cumulative price sensitivity curve summary
- [ ] Acceptable price range (PMC-PME) and Optimal Price Point (OPP) report
- [ ] 3-tier Good-Better-Best packaging matrix with feature fences and gross margin check
- [ ] Pricing rollout and legacy customer communication plan
