根據 SKILL.md 的內容與 Output Format 撰寫範例檔案 (Based on the contents of SKILL.md and its Output Format, write the example file directly.)

```markdown
# Example: SaaS Co-Founders Choosing a Company Type

## Scenario

Amy and Kevin are two engineers planning to launch an HR SaaS product for small and medium-sized businesses in Taiwan (working name: **Hiro HR**). Both currently hold full-time jobs and plan to go full-time in Q3 2026.

Their questions:
- Should they register a sole proprietorship (行號) or a company first?
- They've heard a limited company (有限公司) can be set up very quickly. Is that better?
- They plan to raise an angel round (target NT$5 million) in 6 months. Does that affect the choice?
- Both are ROC citizens, and they will rent an office in Taipei City.

---

## Analysis

### Step 1: Clarify the Key Decision Variables

| Variable | Hiro HR's Situation |
|------|---------------|
| Number of founders | 2 |
| Short-term cash flow | NT$1 million self-funded startup capital (NT$500,000 from each) |
| 6-month goal | Angel round of NT$5 million |
| Product nature | B2B SaaS handling employee personal data (the PDPA applies) |
| Nationality | Both are ROC citizens |

**Conclusion triggered by the IRON LAW**: An angel round means issuing shares, convertible bonds, or SAFEs. A sole proprietorship cannot issue shares; a limited company has restricted share transfers and cannot issue an ESOP or offer shares to the public. **The only suitable option is a company limited by shares (股份有限公司)**.

---

### Step 2: Rule Out Unsuitable Entities

**Sole proprietorship (行號)**: Amy and Kevin would each bear unlimited liability, and it cannot accept outside investment at all. Ruled out.

**Limited company (有限公司)**: It is quick to set up, but:
- Share transfers require the consent of all shareholders
- It cannot issue convertible bonds to investors
- It cannot support an ESOP to attract early employees
Ruled out (even though it is more convenient to set up in the short term).

---

### Step 3: Incorporation Path for a Company Limited by Shares

**Phase 1: Before Incorporation (planned 2026/07/01–07/14)**

1. **Company name pre-check**: Use the Ministry of Economic Affairs company name pre-check system to see whether "台灣翔昱科技股份有限公司" (the official Chinese name of Hiro HR) is available. Prepare 2–3 alternative names at the same time.
2. **Draft the articles of incorporation**: Commission an accounting firm to draft them, specifying:
   - Common shares with a par value of NT$10 per share
   - Authorized shares: 10 million (leaving room for dilution)
   - Issued shares: 2 million initially (NT$1 million paid in out of NT$20 million par-value capital)
3. **Preparatory office account**: Open a preparatory office account at Taipei Fubon Bank, with Amy and Kevin each depositing NT$500,000.
4. **CPA capital verification**: Engage a CPA to issue a verification report (fee about NT$8,000–12,000).

**Phase 2: Company Registration (planned 2026/07/15–07/28)**

5. **File with the Ministry of Economic Affairs**: Apply online for company incorporation and obtain the **Unified Business Number (統一編號, 統編)**.
6. **Business registration**: Complete business registration with the Taipei City Commerce Department, including `IZ99` (software services) among the registered business items.
7. **Report to the National Taxation Bureau**: Complete tax registration at the Taipei National Taxation Bureau (since the registered address is in Taipei City), choosing "VAT filing method: general tax calculation" (monthly filing).
8. **Bureau of Labor Insurance**: Deferred for now since there are no employees initially; it must be completed before the first employee starts.

**Phase 3: After Incorporation (from 2026/08)**

9. **Company bank account**: Open a company account at Taipei Fubon using the Unified Business Number, about 3–5 business days after the number is obtained.
10. **E-invoice value-added service center**: A B2B SaaS issues invoices bearing the customer's Unified Business Number, so apply to the Ministry of Finance E-Invoice Platform (see tw-einvoice-guide).
11. **Personal data privacy policy**: Because the product handles employee personal data, prioritize engaging a lawyer to draft a PDPA-compliant privacy policy (to be completed before launch, budget NT$8,000–12,000).

---

### Step 4: Angel Round Preparation (Q4 2026)

To complete before fundraising:
- **Shareholder Agreement**: Sets founder share lock-up (recommended 4-year vesting with a 1-year cliff). Cost NT$25,000–40,000 (drafted by a lawyer).
- **Board structure**: After an angel round, investors usually require a representative to sit on the board, so the articles must allow board seat adjustments in advance.
- **IP assignment**: The copyright in the Hiro HR code must be assigned from the founders personally to the company (complete before fundraising due diligence, otherwise investors will flag it).

---

## Result

```markdown
# Taiwan Startup Legal Checklist: Taiwan Xiangyu Technology Co., Ltd. (台灣翔昱科技股份有限公司) (Hiro HR)

## Entity Selection
- Recommended type: Company limited by shares (股份有限公司)
- Rationale: Two founders plan an angel round within 6 months. They need to issue
  common shares, design an ESOP, and may later issue convertible bonds. Neither a
  sole proprietorship nor a limited company can meet the needs of these financing
  instruments, so a company limited by shares is the only option.

## Registration Checklist
- [ ] Company name pre-check (Ministry of Economic Affairs): "台灣翔昱科技" and 2 alternative names
- [ ] Draft articles of incorporation (including the 10 million authorized share design)
- [ ] Deposit NT$1 million capital into the preparatory office account + CPA verification report
- [ ] Company registration (Ministry of Economic Affairs, obtain Unified Business Number)
- [ ] Business registration (Taipei City Commerce Department)
- [ ] Tax registration (Taipei National Taxation Bureau)
- [ ] Bureau of Labor Insurance registration (before the first employee starts)
- [ ] Open company bank account (Fubon)

## Estimated Timeline & Cost

| Step | Timeline | Cost |
|------|----------|------|
| Name pre-check | 3–5 business days | Free |
| Articles drafting + CPA verification | 1–2 weeks | NT$20,000–25,000 |
| Company + business + tax registration | 1–2 weeks | NT$5,000–8,000 (agent fee) |
| E-invoice application | 1 week before launch | NT$0–3,000 |
| Privacy policy (PDPA) | Before launch | NT$8,000–12,000 |
| Shareholder agreement (before fundraising) | Q4 2026 | NT$25,000–40,000 |
| **Subtotal (incorporation phase)** | **About 4 weeks** | **NT$33,000–48,000** |

## Next Steps
1. Confirm availability of "台灣翔昱科技股份有限公司" in the Ministry of Economic Affairs company name pre-check system
2. Contact an accounting firm (ideally have it handle both the articles drafting and the CPA verification to save back-and-forth time)
3. Once the preparatory office account is open, Amy and Kevin each deposit NT$500,000 to complete capital verification
4. As soon as the Unified Business Number is obtained, apply for the company bank account (do not collect payments into a personal account)
5. Complete the PDPA privacy policy before launch to avoid personal data compliance risk
```

> **Note**: This example is for educational purposes and does not constitute legal advice. For the actual incorporation process, consult a licensed accountant (會計師) or lawyer (律師).
```
