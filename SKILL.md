---
name: res-bayesian-evidence-updating
description: >-
  Use when: Evaluating uncertain forecasts, diagnostic tests, market hypotheses, or investment theses as new signals arrive. Applies Bayes' theorem, prior base rates, and likelihood ratios to update probability estimates proportionally as new evidence arrives, avoiding overreaction and base-rate neglect. Produces: Explicit hypothesis definitions (H vs. ~H) with reference-class prior. | Kích hoạt khi cần: Cập nhật nhận định theo xác suất Bayes và tỷ lệ nền Base Rate - Áp dụng định lý Bayes, tỷ lệ nền tiên nghiệm và tỷ số khả năng để điều chỉnh ước lượng xác suất tương xứng khi có bằng chứng mới, tránh phản ứng thái quá hay bỏ qua base rate..
---

# Updating Beliefs Proportionally Using Bayesian Base Rates and Evidence (Cập nhật nhận định theo xác suất Bayes và tỷ lệ nền Base Rate)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-bayesian-evidence-updating`
> **VI Summary:** Áp dụng định lý Bayes, tỷ lệ nền tiên nghiệm và tỷ số khả năng để điều chỉnh ước lượng xác suất tương xứng khi có bằng chứng mới, tránh phản ứng thái quá hay bỏ qua base rate.

## 1. When to Use / Khi nào kích hoạt
- Evaluating uncertain forecasts, diagnostic tests, market hypotheses, or investment theses as new signals arrive.
- Correcting team overreaction to a single dramatic anecdote or noisy early metric.
- Quantifying how much a specific piece of evidence should actually move confidence in a hypothesis.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Base-Rate Anchoring: Always start with an empirical outside-view prior probability before incorporating case-specific details.
- Likelihood Ratio Discipline: Evidence only matters to the extent it is more likely under Hypothesis A than under Hypothesis B.
- Proportional Updating: Update beliefs incrementally via odds multiplication rather than swinging between 0% and 100%.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Hypothesis Pair** | Clear statement of Hypothesis H (true) and its mutually exclusive alternative ~H (false). |
| **Prior Probability P(H)** | Initial base-rate probability (0-100%) grounded in historical reference classes. |
| **New Evidence E** | Observed signal, test result, customer behavior, or data point to evaluate. |
| **Conditional Likelihoods** | Estimated P(E|H) (true positive rate) and P(E|~H) (false positive rate). |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Bayes Odds Form: Posterior Odds = Prior Odds x (P(E|H) / P(E|~H)).
- Diagnosticity Threshold: Evidence with Likelihood Ratio between 0.8 and 1.25 is weak noise and should barely move beliefs.
- Double-Counting Ban: Never apply the same underlying evidence twice through correlated metrics.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Base-rate neglect: jumping to 90% confidence from a noisy signal when the prior base rate is 1%.
- [!] Evaluating P(E|H) without asking P(E|~H) (e.g., forgetting how often false positives occur).
- [!] Treating extreme certainty (0% or 100%) as valid, which makes future Bayesian updating mathematically impossible.

### Verification Checklist
- [ ] Explicit hypothesis definitions (H vs. ~H) with reference-class prior.
- [ ] Likelihood ratio table documenting P(E|H), P(E|~H), and LR.
- [ ] Step-by-step posterior probability calculation with sensitivity range.
- [ ] Recommended high-LR follow-up test to resolve remaining uncertainty.
