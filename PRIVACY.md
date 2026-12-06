# Privacy

QA Workbench keeps all your data on your own PC.

- **Where:** the database and screenshots are in `%APPDATA%\qa-workbench\data`. Uninstalling keeps them; delete that folder to remove them.
- **What is sent over the network:** nothing about your projects. The app runs its own server on `127.0.0.1`, which other computers cannot reach.
- **Browser panel:** pages you open there are loaded from the internet like in any browser, and those sites see your visit. They run in their own storage, apart from your test data.
- **Terminal:** commands you run there have the same access as in Windows Terminal.
- **No analytics, no tracking, no account.**

If a later version adds optional features that send data (for example AI help or a Jira link), they will be off by default, will say what they send before sending it, and this file will be updated.
