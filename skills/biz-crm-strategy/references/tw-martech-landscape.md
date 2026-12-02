# Taiwan Marketing and Sales Technology Stack (MarTech / SalesTech) Landscape

## Technology Categories and Representative Vendors

### 1. Commerce Platforms

**B2C retail**
- **91APP** (Taiwan): End-to-end e-commerce + app + offline integration, the first choice for mid-sized brands
- **Shopline** (Hong Kong / Taiwan): SaaS e-commerce with a low barrier to entry
- **Cyberbiz** (Taiwan): Common among small and mid-sized brands
- **Shopify** (international): Cross-border brands and overseas markets
- **WooCommerce** (open source): High flexibility for self-built sites, moderate technical barrier

**Large-scale / cross-border**
- **Magento / Adobe Commerce**: Large multi-site operations
- **SAP Commerce Cloud**: Enterprise-grade integration
- **Salesforce Commerce Cloud**: Large B2C brands

### 2. CRM Systems

**B2B, sales-oriented**
- **Salesforce** (global leader): Large enterprises, rich ecosystem, complete consulting ecosystem
- **HubSpot**: Friendly entry point for small and mid-sized businesses, integrated marketing
- **Microsoft Dynamics 365**: Integrates with Office / ERP
- **Zoho CRM**: Good value for money, small and mid-sized businesses

**Taiwan local**
- **Digiwin CRM (鼎新電腦 CRM)**: Familiar to traditional industries and manufacturing
- **Trade-Van CRM (關貿網路 CRM)**: Mid-sized and large enterprises
- Most Taiwanese SMEs still use an Excel + Email + LINE combination

### 3. Membership / Loyalty Platforms

**Taiwan-native**
- **91APP OMO**: Retail integration
- **Taiwan Mobile OP Membership (台灣大哥大 OP 會員)**: Cross-industry alliance
- **PX Pay (全聯 PX Pay)**: PX Mart's in-house system
- **Open Point** (7-Eleven operator Uni-President): Cross-industry alliance

**International**
- **Yotpo Loyalty**: E-commerce membership
- **Annex Cloud**: Large-scale retail
- **Salesforce Loyalty Management**: Enterprise-grade

### 4. Marketing Automation

**Entry level**
- **Mailchimp**: Mainly small-scale EDM (email direct marketing)
- **Omnichat** (Taiwan): LINE + FB Messenger automation
- **Freemind** (Taiwan): AI-driven marketing automation

**Mid-tier**
- **Braze**: Mainly for mobile apps
- **Iterable**: Cross-channel orchestration
- **HubSpot Marketing Hub**: Integrated with CRM

**Enterprise**
- **Salesforce Marketing Cloud**: Complete Journey Orchestration
- **Adobe Journey Optimizer**: Integrates with the Adobe ecosystem
- **Oracle Eloqua**: Strong in B2B

### 5. CDP (Customer Data Platform)

**International**
- **Segment** (Twilio): Developer-friendly
- **Tealium**: Enterprise-grade data integration
- **mParticle**: Mobile-first
- **Adobe Real-Time CDP**: Adobe ecosystem
- **Salesforce Data Cloud**: Salesforce ecosystem

**Taiwan / Asia-Pacific**
- **Vpon** (Taiwan): Travel and retail
- **Pichu** (Taiwan): Small and mid-sized businesses
- **Appier BotBonnie**: Primarily Asia
- **ET (a subsidiary of Perfect Corp. (玩美移動))**: Beauty vertical

**Build vs. buy decision**
- Build: High data sovereignty, high customization flexibility, high technical barrier, starting at NT$ 20 million at minimum
- Buy: Fast to launch, annual fee of NT$ 3–8 million, limited customization flexibility

### 6. Analytics and BI

**Free / low-cost**
- **Google Analytics 4**: Basic website analytics
- **Google Data Studio / Looker Studio**: Free visualization
- **Metabase** (open source): Dashboards

**Enterprise**
- **Tableau** (Salesforce): Leading in visualization
- **Microsoft Power BI**: Integrates with the Microsoft ecosystem
- **Looker** (Google Cloud): Complete data modeling
- **Qlik Sense**: Self-service analytics

### 7. Advertising Technology (AdTech)

**Ad platforms**
- Google Ads, Meta Ads, LINE Ads Platform, TikTok Ads, Shopee Ads (蝦皮廣告)

**Tracking and attribution**
- **AppsFlyer**: Mobile attribution
- **Adjust**: Similar to AppsFlyer
- **Google Campaign Manager**: Cross-channel advertising

### 8. Customer Service / Chat

**Instant messaging**
- **LINE Official Account**: Taiwan's number one channel
- **LINE Shopping**: Transaction integration

**Customer service systems**
- **Zendesk**: International standard
- **Freshdesk**: Good value for money
- **Intercom**: SaaS customer service

**Chatbots**
- **Omnichat**, **BotBonnie** (Appier), **ChatBot.com**

## Typical MarTech Stack Combinations for Taiwanese Companies

### Combination A: Small and mid-sized e-commerce (annual revenue < NT$ 300 million)
```
電商平台：Shopline / Cyberbiz
會員系統：平台內建
EDM：Mailchimp / 平台內建
LINE：LINE 官方帳號 + Omnichat
分析：GA4 + Shopline / Cyberbiz 後台
成本：年 50–150 萬
```
Translation of the block above:
- Commerce platform: Shopline / Cyberbiz
- Membership system: built into the platform
- EDM: Mailchimp / built into the platform
- LINE: LINE Official Account + Omnichat
- Analytics: GA4 + Shopline / Cyberbiz back end
- Cost: NT$ 500,000–1.5 million per year

### Combination B: Mid-sized brands (NT$ 300 million–3 billion)
```
電商平台：91APP（含 App）
會員系統：91APP OMO
CRM：HubSpot / 關貿
行銷自動化：91APP Marketing / Omnichat
分析：GA4 + Looker Studio / Power BI
LINE：多通路 LINE CRM 整合
成本：年 300–800 萬
```
Translation of the block above:
- Commerce platform: 91APP (including App)
- Membership system: 91APP OMO
- CRM: HubSpot / Trade-Van
- Marketing automation: 91APP Marketing / Omnichat
- Analytics: GA4 + Looker Studio / Power BI
- LINE: Multi-channel LINE CRM integration
- Cost: NT$ 3–8 million per year

### Combination C: Large retail / financial services (> NT$ 3 billion)
```
電商平台：Salesforce Commerce Cloud / 自建
CRM：Salesforce Sales Cloud
行銷自動化：Salesforce Marketing Cloud / Braze
CDP：Segment / Tealium / 自建
會員：自建或 Salesforce Loyalty
資料倉儲：BigQuery / Snowflake
分析：Tableau / Looker
成本：年 3,000 萬以上
```
Translation of the block above:
- Commerce platform: Salesforce Commerce Cloud / self-built
- CRM: Salesforce Sales Cloud
- Marketing automation: Salesforce Marketing Cloud / Braze
- CDP: Segment / Tealium / self-built
- Membership: self-built or Salesforce Loyalty
- Data warehouse: BigQuery / Snowflake
- Analytics: Tableau / Looker
- Cost: NT$ 30 million or more per year

### Combination D: B2B manufacturing / technology
```
CRM：Salesforce / Microsoft Dynamics
行銷自動化：HubSpot / Pardot
ABM 工具：Demandbase / 6sense（少數）
分析：Power BI / Tableau
LinkedIn Sales Navigator
成本：年 500–2,000 萬
```
Translation of the block above:
- CRM: Salesforce / Microsoft Dynamics
- Marketing automation: HubSpot / Pardot
- ABM tools: Demandbase / 6sense (a minority)
- Analytics: Power BI / Tableau
- LinkedIn Sales Navigator
- Cost: NT$ 5–20 million per year

## Selection Decision Tree

```
Q1：年度行銷技術預算？
  < 100 萬 → 組合 A（中小）
  100–500 萬 → 組合 B（中型）
  500–3,000 萬 → 組合 B+ 升級組件
  > 3,000 萬 → 組合 C（大型）

Q2：是 B2B 還是 B2C？
  B2B → Salesforce 或 HubSpot 為中心
  B2C → 電商平台 + 會員系統為中心
  混合 → 雙軌（兩套系統少交集）

Q3：有沒有 App？
  有 → Braze 等行動優先工具優先
  無 → 網頁 + EDM + LINE 為主

Q4：資料分散度？
  1–2 系統 → 不需 CDP
  3–5 系統 → 考慮 CDP
  > 5 系統 → 強烈需要 CDP

Q5：團隊技術能力？
  低 → SaaS 為主、避免自建
  中 → SaaS + 部分自建
  高 → 可混合，甚至完全自建
```
Translation of the block above:
- Q1: Annual marketing technology budget?
  - < NT$ 1 million → Combination A (small and mid-sized)
  - NT$ 1–5 million → Combination B (mid-sized)
  - NT$ 5–30 million → Combination B+ with upgraded components
  - > NT$ 30 million → Combination C (large)
- Q2: B2B or B2C?
  - B2B → Centered on Salesforce or HubSpot
  - B2C → Centered on the commerce platform + membership system
  - Hybrid → Dual track (the two systems have little overlap)
- Q3: Do you have an app?
  - Yes → Prioritize mobile-first tools such as Braze
  - No → Mainly web + EDM + LINE
- Q4: How dispersed is your data?
  - 1–2 systems → No CDP needed
  - 3–5 systems → Consider a CDP
  - > 5 systems → A CDP is strongly needed
- Q5: Team technical capability?
  - Low → Mainly SaaS, avoid building your own
  - Medium → SaaS + some self-built
  - High → Can mix, or even build everything yourself

## Common Procurement Pitfalls

### Pitfall 1: Feature worship
**Symptom**: Impressed by every feature in the vendor demo, ticking every box
**Consequence**: 80% of features go unused while the annual fee stays high
**Fix**: List your own 3–5 core requirements first, then choose

### Pitfall 2: The consulting-fee black hole
**Symptom**: A system with a NT$ 5 million annual fee comes with NT$ 15 million in consulting fees
**Consequence**: The implementation period runs 12–18 months, over budget and over schedule
**Fix**: Ask up front about the ratio of implementation to ongoing consulting fees

### Pitfall 3: Organization not aligned
**Symptom**: The tool is bought but nobody is responsible for using it
**Consequence**: It becomes an idle asset managed by the IT department
**Fix**: Before purchasing, designate the users and the person accountable for KPIs

### Pitfall 4: Data not cleaned
**Symptom**: After go-live the system is garbage-in, garbage-out (GIGO)
**Consequence**: All analysis is untrustworthy
**Fix**: Run a data quality audit before purchasing

### Pitfall 5: Vendor lock-in
**Symptom**: Locked into a single ecosystem (such as the full Salesforce suite)
**Consequence**: Price increases every year, and the cost of switching platforms is extremely high
**Fix**: Keep a multi-vendor strategy, with at least the critical data being portable

## Compliance and Information Security

**Taiwan-specific points to note**
- PDPA (Personal Data Protection Act (個資法)): Consent mechanisms, data retention, right to be forgotten
- Cross-border data: Using overseas AWS / Google Cloud regions needs assessment
- GDPR: Compliance is required if you have European customers
- Financial Supervisory Commission (金管會) rules: The financial industry has special data-handling requirements

**Common tools**
- **OneTrust**: Consent management
- **TrustArc**: Privacy governance
- **Built-in consent**: Most MarTech SaaS products already include basic functionality

## Future Trends (2025–2027)

1. **AI embedded everywhere**: Every tool has AI features (Salesforce Einstein, HubSpot AI)
2. **After the cookie phase-out**: First-party data becomes more important and the role of the CDP rises
3. **Deeper LINE integration**: Unique to Taiwan, with LINE services integrated into each CRM
4. **Verticalized SaaS**: More industry-specific tools (such as beauty, insurance, and specific B2B verticals)
5. **Low-code**: Marketing teams can configure things themselves, reducing dependence on IT
6. **Retail Media Network**: Retail brands build their own advertising media
