# External Attack Surface Review

A PowerShell-based workflow for running repeatable quarterly Nmap scans against authorized public IP addresses and CIDR ranges.

The script produces:

- Human-readable TXT output
- Machine-readable XML output
- Quarterly evidence folders
- Scan execution logs
- ZIP archives for retention and auditing

---

## Purpose

This project supports recurring external attack-surface reviews by helping answer:

- Which public hosts are responding?
- Which services are exposed externally?
- What changed between quarterly reviews?
- Does the IP inventory match reality?
- Is there auditable evidence that the review was performed?

> Use this script only against systems and address ranges you own or are explicitly authorized to assess.

---

## Features

- Stores authorized external targets in a PowerShell array
- Supports individual IP addresses and CIDR ranges
- Performs Nmap SYN scans
- Performs Service Version Detection
- Performs OS Detection
- Creates quarterly output folders
- Creates TXT and XML output
- Generates scan logs
- Displays scan progress
- Creates ZIP archives while preserving original files

---

## Requirements

- Windows PowerShell 5.1 or newer
- Nmap installed
- Administrative rights for SYN Scanning and OS Detection
- Authorization to scan all configured targets

Verify Nmap installation:

```powershell
nmap --version
```

---

## Repository Structure

```text
external-attack-surface-review/
├── Invoke-ExternalAttackSurfaceReview.ps1
├── README.md
└── .gitignore
```

Generated results:

```text
C:\Security\NmapScans\
├── 2027-Q1\
│   ├── 203.0.113.0_29_scan.txt
│   ├── 203.0.113.0_29_scan.xml
│   ├── ScanLog.txt
│
└── 2027-Q1.zip
```

---

## Configuration

Populate the target list with authorized external addresses.

Example:

```powershell
$IPs = @(
    "203.0.113.0/29",
    "198.51.100.25",
    "192.0.2.64/27"
)
```

Do not commit real organizational addresses to a public repository.

---

## Nmap Command

```powershell
nmap -v -Pn -sS -sV -O `
    -oN $TxtOutput `
    -oX $XmlOutput `
    $IP
```

### Nmap Options

| Option | Purpose |
|----------|----------|
| `-v` | Verbose output |
| `-Pn` | Skip host discovery |
| `-sS` | SYN Scan |
| `-sV` | Service Version Detection |
| `-O` | Operating System Detection |
| `-oN` | Text Output |
| `-oX` | XML Output |

---

## Usage

Run from an elevated PowerShell session:

```powershell
Set-ExecutionPolicy -Scope Process Bypass

.\Invoke-ExternalAttackSurfaceReview.ps1
```

To stop a running scan:

```text
Ctrl+C
```

---

## Quarterly Scheduling

Recommended schedule:

- January 1
- April 1
- July 1
- October 1

### Windows Task Scheduler

Program:

```text
powershell.exe
```

Arguments:

```text
-NoProfile -ExecutionPolicy Bypass -File "C:\Security\Scripts\Invoke-ExternalAttackSurfaceReview.ps1"
```

Recommended Task Scheduler options:

- Run whether user is logged on or not
- Run with highest privileges
- Use a dedicated service account when appropriate
- Retain evidence for audit purposes

---

## Output and Logging

Results are organized by quarter:

```text
2027-Q1
2027-Q2
2027-Q3
2027-Q4
```

The log includes:

- Quarter
- Scan Start Time
- Scan End Time
- Executing User
- Executing Computer
- Target Start Times
- Target Completion Times
- Elapsed Time
- ZIP Archive Location

ZIP creation does not remove original files.

---

## Recommended Review Process

After each quarterly scan:

1. Verify all targets were scanned.
2. Review exposed services.
3. Investigate unexpected hosts.
4. Compare with the previous quarter.
5. Validate inventory accuracy.
6. Record remediation actions.
7. Preserve output for evidence.

---

## Security and Privacy

Do not publish:

- Real external IP inventories
- Scan result files
- Internal hostnames
- Credentials
- API keys
- Organizational architecture details

Example `.gitignore`:

```gitignore
Targets.ps1
Targets.csv

*.xml
*.txt
*.zip
*.log

.env
config.json
secrets.json

.vscode/
.idea/

Thumbs.db
.DS_Store
```

---

## Current Capabilities

- [x] Scan individual public IPs
- [x] Scan CIDR ranges
- [x] Generate TXT output
- [x] Generate XML output
- [x] Create quarterly folders
- [x] Generate logs
- [x] Display progress
- [x] Create ZIP archives
- [x] Preserve original output files

---

## Planned Enhancements

- [ ] Load targets from CSV
- [ ] Compare scans with previous quarters
- [ ] Generate executive summaries
- [ ] Highlight newly exposed services
- [ ] Highlight removed services
- [ ] Maintain approved-port baselines
- [ ] Flag high-risk services
- [ ] Send notification emails
- [ ] Automatically produce audit reports

---

## Disclaimer

This tool is intended for authorized defensive security assessments.

Ensure that all targets are owned by or explicitly authorized for testing before running any scans. Unauthorized scanning may violate policy, contracts, or law.

The operator is responsible for confirming scope, authorization, timing, and operational impact before execution.
