# Data and AI Implementation Practice Notes

## Data Maturity

### Five-Level Path

**L1: Scattered and chaotic**
- Data lives in Excel, on paper, and across various systems
- No quality controls
- No shared definitions

**L2: Departmental**
- Departmental data warehouses
- Fixed reports
- Quality still needs improvement

**L3: Integrated**
- Enterprise data platform (EDW / Data Lake)
- Self-service analytics
- Data governance

**L4: Intelligent**
- AI / ML embedded in processes
- Real-time / predictive analytics
- Data-driven decision-making culture

**L5: Product-oriented**
- Data itself is a product
- External APIs
- Ecosystem collaboration

## Data Governance

### Core Elements

**1. Data Owner**
- Each data domain has a responsible business executive
- Not an IT person (but works with IT)

**2. Data Quality**
- Six dimensions: accuracy, completeness, consistency, timeliness, uniqueness, validity
- Regular assessment and improvement plans

**3. Data Catalog**
- An inventory of all data assets
- Includes metadata, users, and permissions

**4. Data Standards**
- Master Data definitions
- Coding rules
- Field formats

**5. Data Security and Privacy**
- Access control
- Encryption
- Compliance with personal data protection law
- Data masking

### Data Governance Organization

**Chief Data Officer (CDO / CDA)**
- Organization-level role
- Reports directly to the CEO or CIO

**Data Governance Council**
- Business executives + CDO + CIO
- Meets monthly
- Decides: policies and priorities

**Data Stewards**
- Sit in each business department
- Responsible for data quality
- Run day-to-day governance

## Data Platform Architecture

### Traditional vs. Modern

**Traditional Data Warehouse**
- ETL (Extract, Transform, Load)
- Structured data
- Fixed schema

**Modern Data Lake / Lakehouse**
- ELT (Extract, Load, Transform)
- Structured + semi-structured + unstructured data
- Schema-on-Read

**Lakehouse architecture (2020+)**
- Combines the advantages of a Data Lake and a Warehouse
- Representative examples: Databricks Delta Lake, Snowflake

### Common Technology Combinations

**Public cloud**
- AWS: S3 + Glue + Redshift + EMR
- Azure: Data Lake Storage + Synapse + Fabric
- GCP: GCS + BigQuery + Dataflow

**On-premises / hybrid**
- Hadoop / Spark
- Snowflake (multi-cloud)
- Databricks (multi-cloud)

**Common choices among Taiwanese companies**
- Large listed companies: Snowflake, Databricks, AWS / Azure enterprise plans
- Mid-sized: a single cloud, managed services
- Small: SaaS BI (Tableau, Power BI, Looker)

### Data Platform Components

- Ingestion: Kafka, Airflow
- Storage: S3, ADLS, GCS
- Compute: Spark, Snowflake, BigQuery
- Governance: Collibra, Alation
- BI: Tableau, Power BI, Looker
- ML platform: Databricks, SageMaker, Vertex AI

## A Practical Path to AI Implementation

### Five-Step Method

**Step 1: Define the business problem**
- Not "we want to do AI," but "which business problem is worth solving with AI"
- Five screening criteria:
  1. The problem is clear
  2. Plenty of historical data exists
  3. The decision can be quantified
  4. The return on investment can be estimated
  5. The organization can accept AI results

**Step 2: Assess data readiness**
- Is there enough data?
- What is the data quality?
- Is there labeled data?

**Step 3: Model development**
- PoC (Proof of Concept)
- MVP
- Internal evaluation

**Step 4: Deployment and integration**
- MLOps (model deployment)
- Integration into business processes
- User interface

**Step 5: Continuous optimization**
- Model retraining
- User feedback
- Metric tracking

### Common AI Use Cases

**Prediction**
- Sales forecasting
- Demand forecasting
- Attrition prediction
- Default prediction

**Recommendation**
- Personalized product recommendations
- Content recommendations
- Next Best Action (NBA)

**Classification**
- Customer segmentation
- Fraud detection
- Sentiment analysis

**Computer vision**
- Quality inspection
- Customer counting
- Facility monitoring

**NLP**
- Chatbots
- Contract review
- Customer service automation

**Generative AI (2023+)**
- Content generation
- Code
- Customer service
- Summarization

## Enterprise Applications of Generative AI

### Use Cases

**Productivity**
- Document drafting and summarization
- Meeting minutes
- Code generation

**Customer interaction**
- Intelligent customer service
- Personalized marketing copy
- Product documentation

**Knowledge management**
- Internal Q&A systems
- Document search
- Training data generation

**Decision support**
- Report analysis
- Risk assessment
- Scenario simulation

### Adoption Challenges

**1. Information security**
- Does company data get sent outside?
- Risk of data leakage

**2. Accuracy**
- Hallucination
- Verification processes needed

**3. Compliance**
- Copyright
- Personal data protection law
- Industry regulations

**4. Cost**
- API cost
- Model training cost
- In-house (self-built) cost

**5. Talent**
- Prompt Engineering
- LLM Ops
- AI application architecture

### Enterprise Adoption Strategy

**Layer 1: Tool adoption (Tools)**
- ChatGPT Enterprise, Microsoft Copilot, Google Gemini for Workspace
- Rolled out to all employees

**Layer 2: Application integration (Integration)**
- Integrate with existing systems (CRM, knowledge base)
- Prompt + Context design

**Layer 3: Customization**
- RAG (Retrieval Augmented Generation)
- Fine-tuning
- Agent design

**Layer 4: Building your own model (Build)**
- Domain-specific LLMs
- Sovereign data
- Large enterprises, heavy capital investment

## AI Governance

### AI Ethics Principles
- Fairness (free of bias)
- Transparency (explainable)
- Accountability (a responsible owner)
- Privacy
- Robustness (safety)

### Handling Bias
- Data bias
- Algorithmic bias
- Deployment bias

**Tools**:
- Fairness toolkits (IBM AIF360, Google What-If)
- Regular audits

### Explainability
- SHAP, LIME
- Choose by scenario (healthcare and finance require a high degree of explainability)

### Enterprise AI Ethics Committee
- Cross-functional membership
- Policies and guidelines
- Reviews high-risk AI cases

### Accountability for AI Decisions
- Semi-automated (human in the loop)
- Fully automated
- Different principles for different scenarios

## KPIs for Data and AI

### Data Layer
- Data quality score
- Data coverage (completeness)
- Number of self-service analytics users
- Data API call volume

### AI Layer
- Number of models (in deployment)
- Model accuracy (against business metrics)
- AI-related revenue / cost savings
- User acceptance

### Governance Layer
- Frequency of data governance meetings
- Data Steward coverage
- Number of AI ethics review cases

## Common Data × AI Failures at Taiwanese Companies

### Failure 1: No CDO, and no data governance
- Departmental data silos
- AI projects are bound to fail

### Failure 2: The PoC trap
- Pilot succeeds, scale-up fails
- Conditions for scaling were not considered

### Failure 3: Users don't trust it
- The model is highly accurate, but the business doesn't use it
- The business was not involved in the design process

### Failure 4: Unaware of data privacy
- Violations of personal data protection law
- Generative AI leakage

### Failure 5: Talent attrition
- Trained talent gets poached
- No retention mechanism

## Practical Recommendations for Taiwanese Companies

### Small and medium-sized enterprises (< NT$1 billion revenue)
- SaaS first (Tableau, Power BI, Google Analytics)
- Entry-level cloud platforms (AWS, Azure)
- External consultants + a small number of in-house staff
- Do not build your own ML platform

### Mid-sized enterprises (NT$1–10 billion)
- Build a data platform (Snowflake, Databricks SaaS)
- 1–2 CDOs / chief data officers
- A data team of 10–30 people
- 2–5 AI use cases

### Large enterprises (NT$10 billion+)
- Build your own Lakehouse
- A complete governance organization
- A data and AI team of 50+ people
- 10+ AI applications

## Further Reading

- Davenport, T., & Ronanki, R. (2018). Artificial intelligence for the real world. *HBR*.
- Agrawal, A., Gans, J., & Goldfarb, A. (2018). *Prediction Machines*.
- DalleMule, L., & Davenport, T. (2017). What's your data strategy? *HBR*.
- Kleppmann, M. (2017). *Designing Data-Intensive Applications*.
- Wing, J. M. (2021). Trustworthy AI. *Communications of the ACM*.
- NIST AI Risk Management Framework (2023)
- EU AI Act (2024)
- Financial Supervisory Commission (金管會) Guidelines on AI Applications in Finance

---

## Five Major Pitfalls of AI Implementation

### Pitfall 1: Technology first
- Bought an AI platform without knowing what to use it for
- **Fix**: Work backward from the business problem

### Pitfall 2: Insufficient / dirty data
- Low model accuracy
- **Fix**: Build the data foundation first

### Pitfall 3: The pilot trap
- The pilot succeeds, but scaling fails
- **Fix**: Consider scaling conditions when designing the pilot

### Pitfall 4: Organizational resistance
- Users don't trust AI recommendations
- **Fix**: Co-create, be transparent, deliver small wins

### Pitfall 5: ROI is hard to prove
- Return on AI investment is unclear
- **Fix**: Define clear metrics and demonstrate value in stages

## AI Governance

- **AI ethics committee**
- **Bias audit**
- **Explainability**
- **Data privacy** (compliant with personal data protection law)
- **Accountability for AI decisions**

## AI Maturity vs. Risk Matching

| Maturity | Tolerable Risk | Recommended Approach |
|---|---|---|
| Low | Assists humans only | Human makes the final check |
| Medium | Semi-automated | Sample review; disputed cases can be returned to a human |
| High | Fully automated | Strict KPI tracking, anomaly alerts |
