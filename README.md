<div align="center">

<img src="docs/images/logo.png" width="96" alt="QA Workbench logo: a checklist" />

# QA Workbench

**A desktop workbench for manual software testing.**<br />
Requirements, test cases, runs, bugs, traceability and release reports, laid out along the testing life cycle.

[![Latest release](https://img.shields.io/github/v/release/mharcky05/qa-workbench-releases?style=flat-square&label=release)](https://github.com/mharcky05/qa-workbench-releases/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/mharcky05/qa-workbench-releases/total?style=flat-square)](https://github.com/mharcky05/qa-workbench-releases/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-0078D4?style=flat-square&logo=windows&logoColor=white)](#install)

[![Electron](https://img.shields.io/badge/Electron-191970?style=flat-square&logo=electron&logoColor=white)](https://www.electronjs.org/)
[![Next.js](https://img.shields.io/badge/Next.js%2016-000000?style=flat-square&logo=nextdotjs&logoColor=white)](https://nextjs.org/)
[![React](https://img.shields.io/badge/React%2019-20232A?style=flat-square&logo=react&logoColor=61DAFB)](https://react.dev/)
[![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)](https://www.sqlite.org/)

[**Install**](#install) · [**Quick tour**](#quick-tour) · [**Roadmap**](#roadmap) · [**Security**](SECURITY.md)

<br />

<img src="docs/images/overview.png" alt="QA Workbench: the sample project's overview with the seven testing steps and the next step" width="100%" />

<sub>The sample project's overview: the seven testing steps with counts and status, and one "next step" link. The status bar shows the open run, pass rate and open bugs.</sub>

</div>

> [!NOTE]
> QA Workbench is early and Windows-only. Installers are on [Releases](https://github.com/mharcky05/qa-workbench-releases/releases/latest). Your data never leaves your PC; see [PRIVACY.md](PRIVACY.md).

## What you get

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Built around the STLC</h3>
      The left rail follows the testing life cycle: requirements, test plan, runs, bugs, traceability and releases. The overview says where you are and what to do next.
    </td>
    <td width="50%" valign="top">
      <h3>Requirements to test cases</h3>
      Requirements hold positive and negative scenarios, and scenarios hold cases with steps, test data and the expected result. CSV import and export included.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>Fast test runs</h3>
      Pick cases, then mark each one Pass, Fail or Blocked with one key. Failed and blocked cases need the actual result, and you can attach a screenshot.
    </td>
    <td valign="top">
      <h3>Bugs from failures</h3>
      A failed case becomes a bug draft with its steps, expected and actual results already filled in. Set severity and priority, then copy it for Jira.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>Traceability and reports</h3>
      The matrix links every requirement to its cases, latest results and bugs. Releases add a sign-off checklist and a report you can print or save as Markdown.
    </td>
    <td valign="top">
      <h3>Terminal and browser inside</h3>
      PowerShell, Command Prompt, Git Bash and Claude Code tabs open in the project's folder. Ctrl+click a localhost link to open the app you are testing in the browser panel, with DevTools.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>Learn while you test</h3>
      A help panel on every screen explains what it is for and what to do next. The Learn page explains smoke, regression, RTM, severity vs priority and more, with examples.
    </td>
    <td valign="top">
      <h3>Sample project</h3>
      One click loads "Demo: Login app" with requirements, cases, a run with every status, a bug and a release, so you can explore before entering your own work.
    </td>
  </tr>
</table>

## Screenshots

<table>
  <tr>
    <td width="50%"><img src="docs/images/run.png" alt="A test run with Pass, Fail and Blocked cases, and a PowerShell terminal below" /></td>
    <td width="50%"><img src="docs/images/rtm.png" alt="The traceability matrix with the help panel open" /></td>
  </tr>
  <tr>
    <td align="center"><sub><b>Test run</b>: results per case, with a terminal tab underneath</sub></td>
    <td align="center"><sub><b>Traceability</b>: every requirement to its cases, results and bugs, with help on the right</sub></td>
  </tr>
</table>

<a id="install"></a>

## Install

In **PowerShell** on Windows 10 or 11:

```powershell
irm https://raw.githubusercontent.com/mharcky05/qa-workbench-releases/main/install.ps1 | iex
```

This gets the latest [release](https://github.com/mharcky05/qa-workbench-releases/releases/latest), checks the installer's SHA-256 against the checksum published with it, and runs it only if they match. [install.ps1](install.ps1) is short, so read it first if you like. You can also download `QA-Workbench-Setup-<version>.exe` from Releases and run it yourself. It installs for your user only, with no admin rights.

> [!NOTE]
> The installer is not code-signed yet, so Windows SmartScreen shows "Windows protected your PC" the first time. Choose **More info**, then **Run anyway**.

<a id="quick-tour"></a>

## Quick tour

1. Click **Load sample project** and open it.
2. Follow the overview's **Next step** link, or go down the left rail from top to bottom.
3. On **Runs**, open RUN-001, mark a case with <kbd>P</kbd>, <kbd>F</kbd> or <kbd>B</kbd>, and draft a bug from a failure.
4. Press <kbd>F1</kbd> on any screen to see what it is for.

| Keys                             | Action                                              |
| -------------------------------- | --------------------------------------------------- |
| Ctrl+K                           | Command palette: go to a page, action or record     |
| F1 or ?                          | Help panel for the current screen                   |
| P / F / B                        | Mark the selected case Pass, Fail or Blocked (runs) |
| Ctrl+Enter                       | Save the open test case form                        |
| Esc                              | Close the open form, palette or help panel          |
| Ctrl+click a localhost link      | Open it in the browser panel (terminal)             |
| Ctrl+V / Ctrl+C with a selection | Paste / copy in a terminal                          |

<a id="roadmap"></a>

## Roadmap

- [x] STLC layout, command palette, help panel, Learn page and sample project
- [x] Desktop app with terminal and browser panels, installer and one-line install
- [ ] QA lead features: defect lifecycle and retest queue, suites, risk-based priority, exit criteria and sign-off, metrics dashboard
- [ ] Integrations: run Bruno collections and Playwright tests, create Jira issues
- [ ] Optional AI help (off by default, your own key)
- [ ] Screenshots, console errors and terminal output straight into bug drafts

## Security

The app runs its own server on `127.0.0.1` only, and pages in the browser panel cannot reach the terminal or your data. To report a problem privately, see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE)

<br />

<p align="center"><sub>Made by <a href="https://github.com/mharcky05">@mharcky05</a></sub></p>
