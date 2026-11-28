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

<!-- TODO: paste your real journal entries below (from your Coursera portfolio doc). Example structure: -->

## Entry 1 — <!-- TODO: incident title, e.g. "Ransomware at a healthcare clinic" -->
- **Tool(s) used:** <!-- TODO -->
- **Who:** <!-- TODO -->
- **What:** <!-- TODO -->
- **When:** <!-- TODO -->
- **Where:** <!-- TODO -->
- **Why:** <!-- TODO -->
- **Notes:** <!-- TODO -->

## Entry 2 — <!-- TODO: e.g. "Suspicious file hash analyzed in VirusTotal" -->
- **Tool(s) used:** <!-- TODO -->
- ...

## Entry 3 — <!-- TODO: e.g. "Splunk search for failed SSH logins" -->
Example SPL I used:
```splunk
index=main host=mailsv fail* root
```
<!-- TODO: replace with your actual queries and what they showed -->

---

## What I learned
<!-- TODO: 3–4 sentences in your own words. Example: -->
- Writing notes during an investigation, not after, keeps the timeline accurate.
- SIEM searches are only as good as the question you ask — narrowing by host and keyword saved a lot of time.
- <!-- TODO -->

## Screenshots
<!-- TODO: add images to SOC-labs/screenshots/ and link them here, e.g. ![Splunk search](screenshots/splunk-search.png) -->
