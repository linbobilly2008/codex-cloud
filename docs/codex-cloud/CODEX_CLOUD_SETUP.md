# Codex Cloud Setup (For This Repo)

Use this when you choose "Run in cloud" in Codex.

## 1) Push code first

```bash
cd /Users/linbo/Documents/Playground
chmod +x ./scripts/codex-cloud-check.sh
./scripts/codex-cloud-check.sh
git add .
git commit -m "chore: prepare codex cloud run"
git remote add origin <your-repo-url>   # skip if already set
git push -u origin main
```

## 2) In Codex settings (Run in cloud)

Connect repository:
- `<your-repo-url>`

Install command:
```bash
cd kdesign-main && npm install
```

Start command:
```bash
cd kdesign-main && npm start
```

Environment variables:
```env
PROJECT_DIR=kdesign-main
APP_PORT=8000
CONTAINER_PORT=8000
APP_START_CMD=npm start
```

## 3) First cloud task prompt

Copy this prompt into Codex task box:

```text
Open the repository and run the project documentation site.

Steps:
1) Install dependencies in kdesign-main.
2) Start the app with npm start in kdesign-main.
3) Verify startup logs include the listening URL/port.
4) Report the exact local/cloud preview URL and any startup errors.
5) If startup fails, propose the smallest fix and apply it.
```

## 4) Access from another computer

- Log into the same Codex account.
- Open the same cloud task/thread and continue from there.
- Keep final code changes in git (commit/PR) to persist across sessions.
