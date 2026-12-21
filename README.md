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
- Active Directory attack & defense (Kerberoasting, password spraying, detection & remediation)
- Threat modeling & vulnerability assessment (PASTA)
- Enterprise network design (OSPF, VLANs, hierarchical model)
- Software testing, defect reporting & traceability

## 🧰 Tools & Skills

**Security:** Splunk (SPL) · Google SecOps / Chronicle · Wireshark · tcpdump · Suricata · Nmap · NetExec · Rubeus · Kali Linux
**Systems & Networking:** Windows Server / Active Directory · Linux command line · VirtualBox · TCP/IP & OSI model · OSPF · VLANs · access control & encryption
**Programming & Data:** Python · SQL (DDL/DML, transactions, isolation levels) · C · C#
**Testing:** User stories · test cases · defect reports · requirement traceability (RTM) · ERD / DFD modeling

---

## 🛡️ Security Projects

### 🛡️ Active Directory Attack & Defense Home Lab
*December 2026 · self-built lab*

Built a **Windows Server 2025** Active Directory domain from scratch and ran a full attack-and-defense exercise against it.

- Executed a complete attack chain: reconnaissance (**nmap**), password spraying (**NetExec**), and **Kerberoasting** (**Rubeus**).
- Worked around modern Server 2025 defenses — AES-only Kerberos, enforced LDAP signing, and Windows Defender — to extract an AES256 service-ticket hash.
- Detected the activity in Windows Security logs (Events **4769** & **4625**) and remediated: AES-only service accounts, an account lockout policy, and credential rotation.

📄 [Full write-up](SOC-labs/AD-Home-Lab/README.md)

---

### 🎓 Google Cybersecurity Certificate
*Completed October 2026 · Coursera, 9 courses*

Hands-on portfolio artifacts I produced across the certificate's modules:

**📓 Incident Handler's Journal** — *Detection & Response*
- Documented security incidents using the 5 W's (who, what, when, where, why) and the tools used to investigate.
- Analyzed alerts and logs in **Splunk** (SPL searches) and **Google SecOps / Chronicle**, and packet captures with **Wireshark, tcpdump, and Suricata**.
- Followed the NIST incident response lifecycle: detection & analysis, containment, eradication, recovery.
📄 [Full write-up](SOC-labs/Incident-Handlers-Journal.md)

**🎯 Threat Modeling & Vulnerability Assessment (PASTA)** — *Assets, Threats & Vulnerabilities*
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
