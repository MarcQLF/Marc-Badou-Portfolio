# 📓 Incident Handler's Journal

**Source:** Google Cybersecurity Professional Certificate — Course 6, *Sound the Alarm: Detection and Response*
**Completed:** October 2026
**Tools:** Splunk, Google SecOps (Chronicle), Wireshark, tcpdump, Suricata

## Purpose
I kept this journal the way a real incident handler would: one entry per incident, written while I investigated, so anyone on the team could pick it up later and understand what happened.

## Journal format
| Field | What I recorded |
|---|---|
| Date / Entry # | When the incident was reviewed |
| Description | Short summary of the incident |
| Tool(s) used | What I used to investigate |
| The 5 W's | Who, what, when, where, why |
| Additional notes | Questions, follow-ups, lessons |

---

## Entry 1 — Kerberoasting & password spray against an Active Directory domain controller
**Date:** December 2026 · **Environment:** self-built Windows Server 2025 AD home lab ([writeup](AD-Home-Lab/README.md))

- **Description:** Detected and responded to a simulated attack on the domain controller of marclab.local. An attacker compromised a low-privileged user via password spraying, then Kerberoasted a service account to pull a crackable credential.
- **Tool(s) used:** Windows Event Viewer (Security log), Active Directory PowerShell module, Group Policy. (Attacker side, for context: nmap, NetExec, Impacket, Rubeus.)
- **Who:** A compromised standard domain user account (lgarcia).
- **What:** Event 4625 (failed logons) showed a password-spray pattern across many accounts; Event 4769 (Kerberos service-ticket request) showed that user requesting the svc_sql service account's ticket — the Kerberoasting footprint — using AES256 (type 0x12).
- **When:** Reviewed in the DC Security log right after the attack, by filtering for Event IDs 4625 and 4769.
- **Where:** Domain controller DC01 (192.168.10.10); service account svc_sql in the IT OU.
- **Why:** Weak user and service-account passwords made the accounts viable targets; the objective was to catch the activity in logs and remediate it.
- **Notes / Response:** Rotated the compromised and service-account passwords; set the service account to AES-only with a 25+ char passphrase; applied an account lockout policy (5 attempts / 15 min); restored host AV. Key takeaway: a standard user requesting a service-account ticket, and a burst of 4625s across accounts, are high-value SIEM alerts.

---

<!-- TODO: paste your real Coursera journal entries below (from your portfolio doc). Example structure: -->

## Entry 2 — <!-- TODO: incident title, e.g. "Ransomware at a healthcare clinic" -->
- **Tool(s) used:** <!-- TODO -->
- **Who:** <!-- TODO -->
- **What:** <!-- TODO -->
- **When:** <!-- TODO -->
- **Where:** <!-- TODO -->
- **Why:** <!-- TODO -->
- **Notes:** <!-- TODO -->

## Entry 3 — <!-- TODO: e.g. "Suspicious file hash analyzed in VirusTotal" -->
- **Tool(s) used:** <!-- TODO -->
- ...

## Entry 4 — <!-- TODO: e.g. "Splunk search for failed SSH logins" -->
Example SPL I used:
```splunk
index=main host=mailsv fail* root
```
<!-- TODO: replace with your actual queries and what they showed -->

---

## What I learned
- A standard user requesting a service account's Kerberos ticket (Event 4769) is a classic Kerberoasting signal; a burst of failed logons (Event 4625) across many accounts points to password spraying.
- Writing notes during an investigation, not after, keeps the timeline accurate.
- SIEM searches are only as good as the question you ask — narrowing by host and keyword saved a lot of time.

## Screenshots
<!-- TODO: add images to SOC-labs/screenshots/ and link them here, e.g. ![Splunk search](screenshots/splunk-search.png) -->
