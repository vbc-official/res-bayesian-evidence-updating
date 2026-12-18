# Updating Beliefs Proportionally Using Bayesian Base Rates and Evidence (Cập nhật nhận định theo xác suất Bayes và tỷ lệ nền Base Rate)

> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-bayesian-evidence-updating` | **License:** MIT

- **EN:** Applies Bayes' theorem, prior base rates, and likelihood ratios to update probability estimates proportionally as new evidence arrives, avoiding overreaction and base-rate neglect.
- **VI:** **Cập nhật nhận định theo xác suất Bayes và tỷ lệ nền Base Rate** - Áp dụng định lý Bayes, tỷ lệ nền tiên nghiệm và tỷ số khả năng để điều chỉnh ước lượng xác suất tương xứng khi có bằng chứng mới, tránh phản ứng thái quá hay bỏ qua base rate.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Updating Beliefs Proportionally Using Bayesian Base Rates and Evidence** (**Cập nhật nhận định theo xác suất Bayes và tỷ lệ nền Base Rate**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Evaluating uncertain forecasts, diagnostic tests, market hypotheses, or investment theses as new signals arrive.
- Correcting team overreaction to a single dramatic anecdote or noisy early metric.
- Quantifying how much a specific piece of evidence should actually move confidence in a hypothesis.

**Sample Prompts (EN / VI):**
- *"Use `res-bayesian-evidence-updating` to execute Updating Beliefs Proportionally Using Bayesian Base Rates and Evidence for my current project."*
- *"Áp dụng skill `res-bayesian-evidence-updating` (Cập nhật nhận định theo xác suất Bayes và tỷ lệ nền Base Rate) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Updating Beliefs Proportionally Using Bayesian Base Rates and Evidence."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Base-Rate Anchoring: Always start with an empirical outside-view prior probability before incorporating case-specific details.
- Likelihood Ratio Discipline: Evidence only matters to the extent it is more likely under Hypothesis A than under Hypothesis B.
- Proportional Updating: Update beliefs incrementally via odds multiplication rather than swinging between 0% and 100%.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Hypothesis Pair** | Clear statement of Hypothesis H (true) and its mutually exclusive alternative ~H (false). |
| **Prior Probability P(H)** | Initial base-rate probability (0-100%) grounded in historical reference classes. |
| **New Evidence E** | Observed signal, test result, customer behavior, or data point to evaluate. |
| **Conditional Likelihoods** | Estimated P(E|H) (true positive rate) and P(E|~H) (false positive rate). |

**Sample JSON Payload (`input.json`):**
```json
{
  "Hypothesis Pair": "<Clear statement of Hypothesis H (true) and its m>",
  "Prior Probability P(H)": "<Initial base-rate probability (0-100%) grounded >",
  "New Evidence E": "<Observed signal, test result, customer behavior,>",
  "Conditional Likelihoods": "<Estimated P(E|H) (true positive rate) and P(E|~H>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Frame Mutually Exclusive Hypotheses
  - Define Hypothesis H and its complement ~H cleanly so probabilities sum to 100%.
  - Avoid vague statements; specify measurable conditions and timeframes.

### Step 2: Establish the Prior from Base Rates
  - Identify the closest empirical reference class to set the prior P(H) and prior odds O(H) = P(H) / (1 - P(H)).
  - Document why the prior is set at that level before looking at the new evidence.

### Step 3: Evaluate Diagnosticity (Likelihood Ratio)
  - Estimate P(E|H): probability of seeing this evidence if H is true.
  - Estimate P(E|~H): probability of seeing this evidence if H is false, then compute LR = P(E|H) / P(E|~H).

### Step 4: Compute Posterior Odds and Probability
  - Multiply Prior Odds by the Likelihood Ratio: Posterior Odds = Prior Odds x LR.
  - Convert back to probability: P(H|E) = Posterior Odds / (1 + Posterior Odds).

### Step 5: Sensitivity Check and Next-Evidence Plan
  - Test how the posterior changes across plausible low/high bounds of P(E|~H).
  - Identify the highest-LR next test or observation that could decisively separate H from ~H.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Bayes Odds Form: Posterior Odds = Prior Odds x (P(E|H) / P(E|~H)).
- Diagnosticity Threshold: Evidence with Likelihood Ratio between 0.8 and 1.25 is weak noise and should barely move beliefs.
- Double-Counting Ban: Never apply the same underlying evidence twice through correlated metrics.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Base-rate neglect: jumping to 90% confidence from a noisy signal when the prior base rate is 1%.
- [!] Evaluating P(E|H) without asking P(E|~H) (e.g., forgetting how often false positives occur).
- [!] Treating extreme certainty (0% or 100%) as valid, which makes future Bayesian updating mathematically impossible.

### Verification Checklist
- [ ] Explicit hypothesis definitions (H vs. ~H) with reference-class prior.
- [ ] Likelihood ratio table documenting P(E|H), P(E|~H), and LR.
- [ ] Step-by-step posterior probability calculation with sensitivity range.
- [ ] Recommended high-LR follow-up test to resolve remaining uncertainty.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/res-bayesian-evidence-updating.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\res-bayesian-evidence-updating` (Windows) or `~/.gemini/config/plugins/res-bayesian-evidence-updating` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/res-bayesian-evidence-updating/` into `.agents/skills/res-bayesian-evidence-updating` or `.claude/skills/res-bayesian-evidence-updating`.

### Repository Layout / Cấu trúc tệp
```text
res-bayesian-evidence-updating/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/res-bayesian-evidence-updating/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
