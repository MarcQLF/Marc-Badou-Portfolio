# 🧪 Quality Health — Software QA Capstone (CIS 480)

**Course:** CIS 480 Software Quality Assurance & Testing, Minnesota State University, Mankato — Fall 2026
**Team:** Group 4 (Healthcare QA), 4 members
**Status:** ✅ Completed December 2026
**Tools:** Go Break Shit QA sandbox · built-in defect-report tool · SQL console & Schema explorer · ERD / DFD modeling

---

## 📌 Summary

My team acted as the QA team for **Quality Health**, a healthcare patient portal running in a live QA sandbox. The scenario client was **CuraLife Health Systems**. Patients use the portal to book appointments, see lab results, message doctors, request refills, and pay bills.

We modeled the system, defined our own test scope, wrote user stories and test cases, ran them against the live app, and logged real defects. As a team we confirmed **22 defects**, traced the most important ones back to requirements, and presented them live with recommended fixes.

---

## 👤 My Role

- Reverse-engineered the database with the **SQL console and Schema explorer** and built the team's **ERDs and DFDs** (27 tables, 3 ERDs, 1 context diagram, 3 Level 1 DFDs).
- Wrote user stories and test cases, ran them in the sandbox, and logged defects through the platform's defect-report tool.
- Found **RQ-01**, the time-zone defect in appointment booking (see below).
- Took on a large share of the testing, documentation, and follow-up to keep our deliverables complete and on time, which meant learning every part of the system, not only one module.

---

## 🎯 Scope

The **lab results module** was a disputed part of the scope, and each team member had to document their own reasoning. I treated lab results as **high-risk**: they hold sensitive patient health information, so a bug there could harm a patient or cause a privacy problem. That decision is where QA and security meet for me, because confidentiality and data integrity are core security ideas too.

Our instructor's rule was that documentation quality matters more than the size of the system tested, so we focused on testing fewer areas well.

---

## 🗺️ Modeling the System

Before testing, I needed to understand how the app actually works. I queried the database to list its tables, columns, and foreign keys, then turned that into diagrams.

### Context diagram (DFD Level 0)
Who sends data into the system and what they get back: patients, providers, admins, family proxy users, and insurance payers.

![Context diagram](images/context-diagram.png)

### Level 1 DFDs
| Booking an appointment | Billing and insurance |
|---|---|
| ![Book an appointment DFD](images/dfd-book-appointment.png) | ![Billing and insurance DFD](images/dfd-billing-insurance.png) |

### ERDs
27 tables were too many for one picture, so I split the ERD into three:

- [ERD 1 — Care and Scheduling](images/erd1-care-scheduling.png) (appointments are the hub table)
- [ERD 2 — Billing, Insurance and Payment Plans](images/erd2-billing-insurance.png)
- [ERD 3 — Access, eCheck-in, Prior Authorization and Notifications](images/erd3-access-checkin-notifications.png)

![ERD 1 — Care and Scheduling](images/erd1-care-scheduling.png)

### What the diagrams told us to test
Modeling paid off. I found places where the **database does not enforce a business rule**, which made them good testing targets:

- Columns like `decidedByAdminId` and `reviewedByProviderId` point to a person but have **no foreign key**, so only the app stops a fake ID.
- `chargeId` in the claims table is **not unique**, so one charge can have many claims. Testing confirmed this as defect **RQ-02**.
- The eCheck-in window (7 days to 1 hour before a visit) is not stored anywhere; the app calculates it. Testing confirmed the app gets it wrong (**RQ-04**).
- Payment-plan progress is saved in two places that could disagree, so we flagged it to test that they stay in sync.

---

## ✅ Sample User Story & Test Case

**User story:** As a patient, I want to see appointment times that match my provider's real working hours in my local time, so that I don't book a visit when the doctor isn't working.

| Test ID | Steps | Expected result | Actual result | Pass/Fail |
|---|---|---|---|---|
| RQ-01 | 1. Log in as a patient. 2. Open appointment booking for a provider. 3. Compare the open slots with the provider's working hours in Central time. 4. Try to book an early-morning slot. | Only slots inside the provider's working hours (Central time) are offered. | Slots are calculated in **UTC instead of local time**, so the patient can book a **3:00 AM** appointment. | ❌ Fail |

---

## 🐞 Defects & Traceability

Our team confirmed **22 defects**. We linked our most important findings back to requirements in a Requirement Traceability Matrix:

| Req ID | Module | Acceptance criteria | Confirmed defect | Found by |
|---|---|---|---|---|
| RQ-01 | Appointments | Book only within the provider's working hours in local time | Slots use UTC, allowing 3:00 AM bookings | **Me** |
| RQ-02 | Insurance | Prevent multiple claims for the same charge | A patient can submit several claims for one charge | Teammate |
| RQ-03 | Patient account | Profile changes stay saved after a refresh | Changes are lost even though a "saved" message appears | Teammate |
| RQ-04 | Appointments | eCheck-in only from 7 days to 1 hour before a visit | eCheck-in allowed more than 7 days early | Teammate |

### From defects to business risk
| Risk | Impact | Recommended fix |
|---|---|---|
| Duplicate insurance claims | Incorrect billing and duplicate claim processing | Block more than one claim per charge |
| Profile changes not saved | Outdated patient contact info despite a save confirmation | Confirm the save succeeded before showing the message |
| Wrong appointment time zones | Bookings outside provider hours | Convert times correctly and enforce local availability |
| Early telehealth access | Patients can join video visits before the scheduled time | Restrict access to the allowed appointment window |

We closed the project with a **live Show & Tell demo**, walking through real test steps and defects in the app.

---

## 💡 What I Learned

- **Testing starts before the first test.** Mapping the data and flows showed me where bugs were likely to hide. If you don't understand the system, you can't test it well.
- **Scope is a risk decision.** Writing down why something is in or out of scope made me think about what could hurt users most.
- **A good defect report needs no follow-up questions.** A specific title, exact steps, expected vs. actual result, and severity. My early reports were too vague; rewriting them taught me more than getting them right the first time would have.
- **Think like someone trying to break it.** Many defects came from empty required fields, invalid or past dates, and special characters, not the "happy path." It's the same mindset I want to use in security work.

### What I'd do differently
- Test in short weekly sessions from day one to leave time for retesting.
- Set up a **Trello** board at the start with owners and due dates for every task.
- Write scenarios in **Cucumber** (Given / When / Then) as a step toward automation.
- Build full traceability from every user story to its test cases and defects.

---

> **Note:** No real patient data was used. Quality Health is a training sandbox with mock data.

## 🤝 Acknowledgments
This write-up was organized and formatted with help from **Claude** (Anthropic's AI assistant), using my own project documents: my individual reflection, my ERD/DFD documentation, and our team's final presentation.
