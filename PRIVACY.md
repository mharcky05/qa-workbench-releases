# Privacy

QA Workbench keeps all your data on your own PC.

- **Where:** the database and screenshots are in `%APPDATA%\qa-workbench\data`. Uninstalling keeps them; delete that folder to remove them.
- **What is sent over the network:** nothing about your projects, unless you use one of the optional features below. The app runs its own server on `127.0.0.1`, which other computers cannot reach.
- **Jira (optional):** when you press "Create in Jira", that bug's text and screenshot go to your own Jira site. Your API token is read from an environment variable and never stored by the app.
- **AI help (optional, off by default):** when you switch it on and press Send, the text shown under "What will be sent" goes to the AI service you chose, with your own key.
- **Tests and checks you run (optional):** Playwright, Bruno, Lighthouse and k6 are your own tools; they visit the addresses you give them.
- **Browser panel:** pages you open there are loaded from the internet like in any browser, and those sites see your visit. They run in their own storage, apart from your test data.
- **Terminal:** commands you run there have the same access as in Windows Terminal.
- **No analytics, no tracking, no account.**
