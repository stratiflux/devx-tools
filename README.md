# Stratiflux DevX Tools

A collection of Developer Experience (DevX) tools to speed up onboarding and development loops at Stratiflux.

## Scripts

- `setup-mac.sh`: One-click setup script for new Mac laptops (installs Homebrew, Docker, Terraform, Node.js).
- `gha-self-hosted-runner/`: Dockerized **linux/amd64** GitHub Actions runner for StratiSell essential CI (Frontend CI, Backend CI, Security). See that folder's README.

## Usage

```bash
chmod +x setup-mac.sh
./setup-mac.sh
```

### Local StratiSell CI runner

```bash
cd gha-self-hosted-runner
cp .env.example .env   # add a fresh RUNNER_TOKEN
docker compose up -d --build
```
