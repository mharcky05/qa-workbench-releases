# QA Workbench

A desktop workbench for manual software testing on Windows: requirements, test cases, runs, bugs, a traceability matrix and release reports in one place, laid out along the software testing life cycle. It has a built-in terminal and browser, so you can start the app you are testing, open it and record results without switching windows.

This repository holds **releases only**. The source code is private.

![Projects and the sample project](docs/images/overview.png)

## Install

**Option 1: download.** Open [Releases](../../releases/latest), download `QA-Workbench-Setup-<version>.exe`, and run it.

**Option 2: one line in PowerShell.**

```powershell
irm https://raw.githubusercontent.com/mharcky05/qa-workbench-releases/main/install.ps1 | iex
```

The one-liner runs [install.ps1](install.ps1) (short, read it first). It downloads the latest release's installer, checks its SHA-256 against the checksum file published with the release, deletes it if they differ, and otherwise runs it.

The installer is not code-signed yet, so Windows SmartScreen shows "Windows protected your PC" the first time. Choose **More info**, then **Run anyway**. It installs for your user only and needs no admin rights.

Requirements: Windows 10 or 11, 64-bit, about 4 GB of free RAM while running.

## What's inside

- Requirements, scenarios and test cases, with CSV import and export
- Test runs with Pass, Fail and Blocked, screenshots, and bug drafts from failed cases
- Traceability matrix and release reports with a sign-off checklist
- A sample project ("Demo: Login app"), a help panel on every screen and a Learn page with QA terms
- Terminal tabs (PowerShell, Command Prompt, Git Bash, Claude Code) and a browser panel with DevTools

![A test run and the terminal](docs/images/run.png)

## Your data

Everything stays on your PC. See [PRIVACY.md](PRIVACY.md).

## Problems and security

Report bugs in [Issues](../../issues). For security problems, see [SECURITY.md](SECURITY.md).
