# StratiSell local GitHub Actions runner (linux/amd64)

Bypass flaky GitHub-hosted capacity for **StratiSell essential CI** while you ship features.
Registers as an org (or repo) self-hosted runner with label `stratisell`.

## What it runs

Workflows use:

```yaml
runs-on: [self-hosted, Linux, X64, stratisell]
```

Today that is wired only for:

| Repo | Workflow |
|---|---|
| `stratisell-frontend` | Frontend CI, Security (code + deps + secrets) |
| `stratisell-backend` | Backend CI, Security (code + deps + secrets) |

Image builds / Playwright / deploy stay on `ubuntu-latest`.

## Prerequisites

- Docker Desktop (or Engine) with **linux/amd64** support
- Fresh runner registration token (Settings → Actions → Runners → New)
- Docker socket access (compose mounts `/var/run/docker.sock` for job service containers)

## Start (x86_64 image)

```bash
cd gha-self-hosted-runner
cp .env.example .env
# paste a NEW token into RUNNER_TOKEN (do not reuse tokens pasted in chat)
docker compose build
docker compose up -d
docker compose logs -f
```

Confirm idle in GitHub: org or repo → Settings → Actions → Runners.

## Apple Silicon note

This image is **amd64**. It works via QEMU on an M-series Mac; Backend CI with `-race` will be slow. Prefer a real x86 Linux box if gates time out.

## Stop / remove

```bash
docker compose down
# unregister happens on container stop when RUNNER_TOKEN is still valid
```

## Security

- Never commit `.env` or bake `RUNNER_TOKEN` into the image.
- Treat this machine as a CI worker: it can run arbitrary workflow code for StratiSell repos once registered.
- Prefer `RUNNER_EPHEMERAL=true` if you want one-job throwaway runners (you must supply a new token each start).
