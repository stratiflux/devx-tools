# Org/self-hosted GitHub Actions runner for StratiSell essential CI.
# Target: linux/amd64 (x86_64), intended to run via Docker Desktop on Apple Silicon too.
ARG RUNNER_VERSION=2.336.0
ARG RUNNER_ARCH=x64
ARG RUNNER_SHA256=04cf0be1aff4c3ec3554466c39124ca250e3effd8873bb7e8d68535aa9505d5d

FROM --platform=linux/amd64 ubuntu:24.04

ARG RUNNER_VERSION
ARG RUNNER_ARCH
ARG RUNNER_SHA256

ENV DEBIAN_FRONTEND=noninteractive \
    RUNNER_ALLOW_RUNASROOT=0 \
    RUNNER_MANUALLY_TRAP_SIG=1

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates \
      curl \
      git \
      jq \
      libicu74 \
      libkrb5-3 \
      liblttng-ust1t64 \
      libssl3t64 \
      libzlib1g \
      sudo \
      unzip \
      zip \
      docker.io \
      postgresql-client \
      ripgrep \
 && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash runner \
 && usermod -aG sudo,docker runner \
 && echo 'runner ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/runner \
 && chmod 0440 /etc/sudoers.d/runner

WORKDIR /home/runner/actions-runner

RUN curl -fsSL -o actions-runner.tar.gz \
      "https://github.com/actions/runner/releases/download/v${RUNNER_VERSION}/actions-runner-linux-${RUNNER_ARCH}-${RUNNER_VERSION}.tar.gz" \
 && echo "${RUNNER_SHA256}  actions-runner.tar.gz" | sha256sum -c - \
 && tar xzf actions-runner.tar.gz \
 && rm actions-runner.tar.gz \
 && ./bin/installdependencies.sh \
 && chown -R runner:runner /home/runner

COPY --chown=runner:runner entrypoint.sh /home/runner/entrypoint.sh
RUN chmod +x /home/runner/entrypoint.sh

USER runner
WORKDIR /home/runner/actions-runner

ENTRYPOINT ["/home/runner/entrypoint.sh"]
