# Marc Badou — Cybersecurity Portfolio

Hands-on cybersecurity portfolio: incident handling, SIEM and packet analysis, enterprise network design, software QA testing, and the certifications I'm working through on the way to a SOC analyst role.


📫 **Email:** marcbadouqlf@gmail.com · 💼 **LinkedIn:** [linkedin.com/in/marcbadou](https://www.linkedin.com/in/marcbadou/) · 📍 Mankato, Minnesota

---

## 👋 About Me

Hi, I'm **Kangah Marc Badou** (Marc), a Computer Information Technology student at **Minnesota State University, Mankato** (B.S. expected Spring 2027, minor in Technical Communication). I've chosen cybersecurity as my career path, with a focus on blue-team work: detecting, investigating, and documenting security incidents.

I'm bilingual in **French and English**, and outside class I work as a Direct Support Professional and run my own small business — so I'm used to clear communication, responsibility for other people, and juggling real deadlines.

## 🎓 Education & Certifications

| | Status |
|---|---|
| B.S. Computer Information Technology — Minnesota State University, Mankato | Expected Spring 2027 |
| Minor in Technical Communication | In progress |
| **Google Cybersecurity Professional Certificate** (Coursera, 9 courses) | ✅ Completed Oct 2026 |
| **CompTIA Security+ (SY0-701)** | 📚 Studying |
| **AWS Certified Cloud Practitioner (CLF-C02)** | 📚 Studying |

Relevant coursework: Information Warfare (CIS 450), Software Quality Assurance & Testing (CIS 480), Database Management, Networking, Employment Law.

## 🔐 Focus Areas

- Incident detection, handling & documentation
- SIEM investigation (Splunk, Google SecOps / Chronicle)
- Network traffic analysis (Wireshark, tcpdump, Suricata)
- Threat modeling & vulnerability assessment (PASTA)
- Enterprise network design (OSPF, VLANs, hierarchical model)
- Software testing, defect reporting & traceability

## 🧰 Tools & Skills

**Security:** Splunk (SPL) · Google SecOps / Chronicle · Wireshark · tcpdump · Suricata · Nmap · Kali Linux
**Systems & Networking:** Linux command line · VirtualBox · TCP/IP & OSI model · OSPF · VLANs · access control & encryption
**Programming & Data:** Python · SQL (DDL/DML, transactions, isolation levels) · C · C#
**Testing:** User stories · test cases · defect reports · requirement traceability (RTM) · ERD / DFD modeling

---

## 🛡️ Security Projects

### 📓 Incident Handler's Journal — Google Cybersecurity Certificate
*October 2026*

A running journal documenting security incidents I investigated during the certificate's Detection and Response course.

- Recorded each incident using the 5 W's (who, what, when, where, why) and the tools used to investigate.
- Analyzed alerts and logs in **Splunk** (SPL searches) and **Google SecOps / Chronicle**.
- Investigated packet captures and network alerts with **Wireshark, tcpdump, and Suricata**.
- Followed the NIST incident response lifecycle: detection & analysis, containment, eradication, recovery.

📄 [Full write-up](SOC-labs/Incident-Handlers-Journal.md)

---

### 🎯 Threat Modeling & Vulnerability Assessment — PASTA
*2026*

- Applied the **PASTA** threat-modeling framework to an application scenario, from business objectives through attack modeling.
- Wrote a vulnerability assessment report identifying threats, vulnerabilities, likelihood, and recommended remediations.
- Covered common attack types: social engineering, malware, and web exploits.

📄 [Full write-up](Projects/Threat-Modeling-PASTA.md)

---

### 🖧 Enterprise Network Design — Phase 2
*2026*

- Designed a multi-site enterprise network using the **3-tier hierarchical model** (core, distribution, access).
- Implemented **multi-area OSPF** routing and **VLAN** segmentation.
- Planned **dual data centers** (United States and Canada) for redundancy and availability.

📄 [Full write-up](Network-labs/Enterprise-Network-Design.md)

---

### 🧪 Software QA Capstone — Healthcare Patient Portal (CIS 480)
*Fall 2026 · Team project · ✅ Completed*

QA testing of **Quality Health**, a live healthcare patient portal (appointments, lab results, prescriptions, billing and insurance) for a scenario client, CuraLife Health Systems.

- Reverse-engineered the database with SQL and built **ERDs and DFDs** for 27 tables, then used them to find rules the database doesn't enforce.
- Wrote user stories and test cases and ran them against the live app; our team confirmed **22 defects**.
- Found a **time-zone bug** that let patients book 3:00 AM appointments (slots calculated in UTC instead of local time).
- Built a requirement traceability matrix, mapped defects to business risk, and presented them in a live demo.

📄 [Full write-up](QA-Testing/Quality-Health-Capstone.md)

---

## 🚧 In Progress

- **SOC home lab** — VirtualBox lab with a Windows domain, Sysmon, and Splunk for practicing detections → [SOC-labs](SOC-labs/)
- **AWS cloud labs** — hands-on practice for the Cloud Practitioner exam → [Cloud-labs](Cloud-labs/)
- **Python security scripts** — small automation tools for log parsing → [Python-Projects](Python-Projects/)
- **Certificates & badges** → [Certifications](Certifications/)

---

## 📈 My Goal

To start my career as a **SOC analyst**, grow into incident response, and keep building cloud security skills — earning Security+ and AWS certifications along the way.
