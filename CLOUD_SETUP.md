# Cloud Access Setup (Cross-Device)

This template lets you run the same project from multiple computers with a persistent cloud runtime.
Default target project is `kdesign-main`.

## 1) Push project to remote git

```bash
git add .
git commit -m "chore: add cloud runtime template"
git remote add origin <your-repo-url>
git push -u origin main
```

## 2) On cloud host (first time)

```bash
git clone <your-repo-url>
cd Playground
chmod +x ./scripts/cloud-bootstrap.sh
./scripts/cloud-bootstrap.sh
# logout + login again (or reconnect SSH) so docker group takes effect
cp .env.example .env
# optional: edit .env if your project path/port/start command differs
# PROJECT_DIR=kdesign-main
# APP_PORT=8000
# CONTAINER_PORT=8000
# APP_START_CMD=npm start
./scripts/cloud-start.sh
```

## 3) Keep terminal session alive with tmux

```bash
# create or attach
./scripts/cloud-attach.sh playground
```

Inside tmux, you can run logs:

```bash
docker compose logs -f app
```

Open in browser:
- `http://<your-cloud-ip>:8000`

Detach without stopping services:
- Press `Ctrl+b`, then `d`

## 4) Access from another computer

```bash
ssh <your-cloud-user>@<your-cloud-ip>
cd Playground
./scripts/cloud-attach.sh playground
```

## 5) Stop services

```bash
./scripts/cloud-stop.sh
```

## Notes
- Most customizations should go into `.env` (`PROJECT_DIR`, `APP_PORT`, `APP_START_CMD`).
- Keep progress in `docs/thread-notes-template.md` (copy to a dated file each session).
