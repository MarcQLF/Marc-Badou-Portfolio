# Active Directory Attack & Defense Home Lab

**Author:** Marc Badou · [LinkedIn](https://www.linkedin.com/in/marcbadou/) · [Portfolio](https://github.com/MarcQLF/Marc-Badou-Portfolio)

## Overview

I built a small enterprise **Active Directory** environment from scratch and ran a complete **attack-and-defense** exercise against it: reconnaissance, a credential (password-spray) attack, and a **Kerberoasting** attack — followed by **detection** in Windows event logs and **remediation** of every weakness. The lab runs fully offline in VirtualBox.

What makes this lab stand out: the domain controller runs **Windows Server 2025**, whose modern Kerberos defaults (AES-only tickets, enforced LDAP signing) **blocked the classic RC4 Kerberoasting attack**. I documented how I understood and worked around each control the way a real attacker would, then re-hardened the domain afterward.

## Lab Architecture

| Host | Role | OS | IP |
|------|------|----|----|
| **DC01** | Domain Controller · DNS · DHCP | Windows Server 2025 | 192.168.10.10 |
| **WIN11-01** | Domain-joined workstation | Windows 11 | DHCP (192.168.10.100-200) |
| **KALI** | Attacker machine | Kali Linux | 192.168.10.101 |

- **Domain:** marclab.local
- **Network:** VirtualBox Internal Network (labnet) — fully isolated from the internet
- **Structure:** OUs for IT / HR / Sales; users and security groups provisioned via PowerShell; a GPO restricting Control Panel access for Sales users

## Tools Used

nmap · NetExec (nxc) · Impacket (GetUserSPNs) · Rubeus · John the Ripper · Windows Event Viewer · Active Directory PowerShell module · Group Policy

## Phase 1 — Build

- Installed Windows Server 2025 and promoted **DC01** to a new forest (marclab.local); configured DNS and a DHCP scope.
- Created OUs (IT / HR / Sales), security groups, and users with a PowerShell script ([Create-LabUsers.ps1](./Create-LabUsers.ps1)).
- Joined **WIN11-01** to the domain and applied a GPO blocking Control Panel for the Sales OU.

## Phase 2 — Attack

### 1. Reconnaissance
nmap -sV 192.168.10.10 identified the host as a domain controller from its open services — Kerberos (88), LDAP (389/636), SMB (445), DNS (53), Global Catalog (3268) — and confirmed the domain marclab.local.

### 2. Password Spray
I enumerated usernames, then sprayed a single weak seasonal password across every account with NetExec. **Result:** compromised one account (lgarcia). **Observation:** Server 2025's SMB authentication rate limiter slowed failed attempts (visible as connection timeouts) but did not stop a one-password spray, which only needs a single guess per user.

### 3. Kerberoasting
I created a SQL service account (svc_sql) with a Service Principal Name (SPN) as a realistic target, then — as the compromised lgarcia — attempted to extract its service ticket for offline cracking.

**The classic attack was blocked by Windows Server 2025:** impacket-GetUserSPNs requests an RC4 ticket and the KDC returned KDC_ERR_ETYPE_NOSUPP — Server 2025 refuses to issue RC4 tickets by default. Even after re-enabling RC4 in the registry and rebooting, the KDC still refused. NetExec's kerberoasting returned the same error.

**Successful AES Kerberoast with Rubeus:** run from a domain-joined context so the LDAP lookup is Kerberos-signed (satisfying Server 2025's enforced LDAP signing), `Rubeus.exe kerberoast /user:svc_sql /nowrap` extracted an **AES256** service ticket (a `$krb5tgs$18$` hash) for offline cracking.

> **Three modern Server 2025 defenses had to be understood and bypassed:** the AES-only KDC (forced AES instead of RC4), Windows Defender (evaded with a folder exclusion), and enforced LDAP signing (satisfied by using a signed Kerberos session instead of a password bind).

## Phase 3 — Detection

I reviewed DC01's Security log in Event Viewer:

- **Event 4769** — a Kerberos service ticket was requested. The Kerberoasting footprint: a request from lgarcia for the svc_sql SPN, encryption type 0x12 (AES256).
- **Event 4625** — a failed logon. The password-spray footprint: many failures across multiple accounts in a short window.

**Detection logic:** a standard user requesting a service account's ticket is abnormal, and a burst of 4625s across many accounts is a classic spray signature. Both are high-value SIEM alerts.

## Phase 4 — Remediation

| Weakness exploited | Fix applied |
|--------------------|-------------|
| Crackable service-account password | Long passphrase (25+ chars) + AES-only encryption; recommend gMSA in production |
| Password spray | Account lockout policy (5 attempts / 15 min) + monitoring Event 4625 bursts |
| Compromised account | Rotated lgarcia's password |
| RC4 weakening (my test change) | Removed the registry override, restored AES-only, restarted the KDC |
| AV exclusion abuse | Restored Defender real-time protection, removed the attacker's folder exclusion |

## Key Takeaways

- End-to-end experience across the full attack lifecycle and the matching blue-team response.
- Hands-on exposure to Windows Server 2025 security controls — AES-only Kerberos, LDAP signing, SMB rate limiting — and why each matters.
- Reading and interpreting Windows Security event logs to detect real attacker activity.

## Screenshots

Captured per stage in the screenshots folder: nmap recon, the NetExec password spray cracking lgarcia, the Rubeus AES256 ticket, Event 4769 in the DC Security log, and the remediation commands on DC01.
