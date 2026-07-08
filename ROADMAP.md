# Cloud Engineer Interview Prep — Balanced Roadmap

A study + build plan for a senior cloud engineer role that asks for **Azure** depth, while learning **GCP** (via the Associate Cloud Engineer specialization). One stream of work, three payoffs: the **ACE cert**, a **GCP portfolio project**, and an **Azure mapping story** — because the concepts transfer and Terraform is cloud-agnostic.

**Example pace used below:** ~6–9 hrs/week. Adjust the timeline to your own.

---

## Principle: six equally-weighted pillars

No single tool or topic is the "backbone." The plan gives equal attention, build effort, and interview-story treatment to six pillars. Terraform is how you *build* each pillar — it's the tool, not the theme.

> Course *hours* aren't identical across pillars (monitoring has the most coursework; architecture has almost none) — so for the thin pillars, effort shifts from watching to building and researching. Equal emphasis, not identical clock time.

---

## The six pillars

Each: what it proves → learn → build (GCP + Azure mirror) → interview story → rough effort.

### 1. Azure platform fluency
- **Proves:** you can operate the target cloud, not just theorize.
- **Learn:** translation, not a course — build the Azure equivalent of every GCP concept.
- **Build:** partially rebuild key pieces (network, storage, app host) in Azure with `azurerm`, real apply/destroy cycles.
- **Story:** "Built it on GCP; here's how I'd run it on Azure — and I have." Plus a GCP→Azure equivalents doc.
- **Effort:** ~14 hrs hands-on Azure.

### 2. Security & governance
- **Proves:** least-privilege, secrets, policy.
- **Learn:** Core Services course (IAM) + IAM in the container courses.
- **Build:** least-privilege service accounts, Secret Manager, an org/project policy, zero hardcoded secrets.
- **Mirror:** IAM→RBAC, service accounts→Managed Identities, Secret Manager→Key Vault, org policy→Azure Policy.
- **Story:** why each permission exists; least-privilege reasoning. Home for HIPAA/healthcare reading.
- **Effort:** ~8 hrs beyond coursework.

### 3. CI/CD & DevOps
- **Proves:** the JD's CI/CD and operational-standards emphasis. *Not in the specialization — built deliberately.*
- **Learn:** self-directed (GitHub Actions / focused CI/CD tutorial).
- **Build:** pipeline that on push builds→tests→pushes image→deploys, via Workload Identity Federation (no long-lived keys).
- **Mirror:** GitHub Actions carries over; native Azure = Azure Pipelines; WIF→Azure AD OIDC.
- **Story:** how you'd institutionalize CI/CD as a standard across teams (senior framing).
- **Effort:** ~10 hrs.

### 4. Monitoring & operations
- **Proves:** monitoring/logging, continuous improvement, RCA.
- **Learn:** Logging & Monitoring + Observability courses (the deepest area).
- **Build:** dashboard, alerting policy, uptime check, one log-based metric.
- **Mirror:** Cloud Monitoring+Logging→Azure Monitor + Log Analytics; uptime→App Insights availability tests.
- **Story:** run an incident, do an RCA, feed it back into improvement. Pair with an on-call STAR story.
- **Effort:** ~6 hrs build beyond coursework.

### 5. Architecture & design
- **Proves:** the senior core — reference architectures, system design, presenting to execs. *Barely in the specialization — built on purpose.*
- **Learn:** study one well-architected landing-zone / hub-spoke reference.
- **Build:** a reference architecture diagram with written design decisions and trade-offs.
- **Mirror:** document the same as an Azure landing zone (hub-and-spoke).
- **Story:** diagram walkthrough + a rehearsed "explain this to a technical exec."
- **Effort:** ~9 hrs (most likely to differentiate you).

### 6. Hybrid / networking
- **Proves:** securely connecting cloud to on-premises.
- **Learn:** Foundation course (VPC/firewall) + Scaling & Automation course (interconnect, VPN).
- **Build:** VPC, subnets, firewall, NAT; **design** an HA VPN to a simulated on-prem network (design-only or spin-up-then-destroy — the gateway is expensive).
- **Mirror:** VPC→VNet, firewall→NSG, Cloud VPN→VPN Gateway, Interconnect→ExpressRoute, pattern→hub-and-spoke.
- **Story:** talk hub-spoke fluently; VPN vs interconnect trade-offs.
- **Effort:** ~7 hrs beyond coursework.

---

## Where Terraform sits

Terraform builds every pillar (networking, security resources, app host, monitoring config). You learn it from the Scaling & Automation course's automation module (a light intro) plus HashiCorp's free tutorials. Because it's cloud-agnostic, the same code drives the Azure mirror work. Essential plumbing across all six pillars — not a seventh pillar, not the headline. See [`terraform-starter-gcp-vs-azure.md`](./terraform-starter-gcp-vs-azure.md).

---

## Cert prep (interleaved)

- Specialization courses feed Pillars 2, 4, 6 as you go.
- After each course, a short practice quiz (cert progress).
- Full practice exams in the back third, alongside the architecture and CI/CD builds.
- Exam-prep course + final practice exams cluster near your target date.

Every week moves both cert and build forward — no "pure cert" or "pure build" weeks.

---

## Effort & timeline (example, ~6–9 hrs/week)

| Block | Hours |
|---|---|
| Specialization coursework | ~74 |
| Cert practice exams + review | ~15 |
| Pillar 1 — Azure hands-on | ~14 |
| Pillar 2 — Security | ~8 |
| Pillar 3 — CI/CD | ~10 |
| Pillar 4 — Monitoring | ~6 |
| Pillar 5 — Architecture | ~9 |
| Pillar 6 — Hybrid/networking | ~7 |
| Soft prep | ~10 |
| **Total** | **~150 hrs** |

| Milestone | Timeline |
|---|---|
| ACE cert-ready | ~10–15 weeks |
| Fully interview-ready | ~4–6 months (~4 at the top of the hours) |

---

## Weekly rhythm (~7.5 hrs/week)

- **Session 1 (3h):** current pillar's coursework or self-directed learning
- **Session 2 (2.5h):** build that pillar in Terraform on GCP; commit
- **Session 3 (2h):** write/build the Azure mirror + a short cert quiz

---

## Soft prep (threaded, not bolted on)

- 6–7 STAR stories, at least one per pillar
- A "teach me something" explanation (the role mentors juniors)
- Light HIPAA / healthcare cloud reading (under Pillar 2)
- Reverse questions tied to the pillars
- One mock interview, out loud, including a design walkthrough

---

## Balance self-check

If your notes are ever 80% Terraform/networking and thin on architecture, governance, and CI/CD — the imbalance is creeping back. Each pillar should end with: something built, an Azure mirror, and one interview story. Six of each, roughly even.
