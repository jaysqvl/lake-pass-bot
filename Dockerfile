# syntax=docker/dockerfile:1.7@sha256:a57df69d0ea827fb7266491f2813635de6f17269be881f696fbfdf2d83dda33e

FROM node:24.22.2-alpine@sha256:8a32c8cf649a49915a66e81e7a609223c708d0adabf288ee3f4077d765542f85 AS frontend-build
WORKDIR /src/web/frontend
COPY web/frontend/package.json web/frontend/package-lock.json ./
RUN npm ci
COPY web/frontend ./
RUN npm run build

FROM golang:1.27.5-bookworm@sha256:d4287285014a0f2664e06158c254c19ac707abbdc2120e66cf6a5b6b6d29ed8f AS go-build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY cmd ./cmd
COPY internal ./internal
COPY --from=frontend-build /src/internal/web/dist ./internal/web/dist
ARG LAKE_PASS_VERSION=dev
ARG LAKE_PASS_REVISION=""
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath \
    -ldflags="-s -w -X github.com/jaysqvl/lake-pass-bot/internal/buildinfo.Version=${LAKE_PASS_VERSION} -X github.com/jaysqvl/lake-pass-bot/internal/buildinfo.Revision=${LAKE_PASS_REVISION}" \
    -o /out/lake-pass-bot ./cmd/lake-pass-bot

FROM mcr.microsoft.com/playwright/python:v1.65.2-noble@sha256:38dd67fc654b56b3cba611e4c8eb71cd33750e1cd29eea2a5dc00b484817a75f

LABEL net.unraid.docker.icon="https://raw.githubusercontent.com/jaysqvl/lake-pass-bot/main/deploy/lake-pass-bot.png" \
    net.unraid.docker.webui="http://[IP]:[PORT:8080]/"

ENV APPDATA_DIR=/appdata \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /app
COPY actions/requirements.lock /tmp/lake-pass-actions-requirements.txt
# Keep the SDK and browser image paired; apply Noble's ABI-compatible security fixes.
# Disable download retries while bootstrapping the fix for CVE-2026-109518.
# Keep the upgrade limited to the security packages already installed.
RUN dbus_packages='dbus dbus-bin dbus-daemon dbus-session-bus-common dbus-system-bus-common dbus-user-session libdbus-1-3' \
    && glibc_packages='libc-bin libc6' \
    && shadow_packages='login passwd' \
    && set -- apt libapt-pkg6.0t64 libssl3t64 openssl libbrotli1 $dbus_packages $glibc_packages $shadow_packages \
    && apt-get -o Acquire::Retries=0 update \
    && LC_ALL=C apt-get --simulate --no-install-recommends --only-upgrade install "$@" > /tmp/lake-pass-security-plan \
    && cat /tmp/lake-pass-security-plan \
    && awk -v allowed="$*" 'BEGIN { split(allowed, names); for (i in names) packages[names[i]] = 1 } \
        /^(Remv|Purg) / { exit 1 } /^Inst / && !($2 in packages) { exit 1 }' /tmp/lake-pass-security-plan \
    && apt-get -o Acquire::Retries=0 --yes --no-install-recommends --only-upgrade install "$@" \
    && dpkg --compare-versions "$(dpkg-query -W -f='${Version}' apt)" ge 2.8.4ubuntu0.1 \
    && dpkg --compare-versions "$(dpkg-query -W -f='${Version}' libapt-pkg6.0t64)" ge 2.8.4ubuntu0.1 \
    && dpkg --compare-versions "$(dpkg-query -W -f='${Version}' libssl3t64)" ge 3.0.13-0ubuntu3.16 \
    && dpkg --compare-versions "$(dpkg-query -W -f='${Version}' openssl)" ge 3.0.13-0ubuntu3.16 \
    && dpkg --compare-versions "$(dpkg-query -W -f='${Version}' libbrotli1)" ge 1.1.0-2ubuntu0.1 \
    && for package in $dbus_packages; do \
        dpkg --compare-versions "$(dpkg-query -W -f='${Version}' "$package")" ge 1.14.10-4ubuntu4.2 || exit 1; \
    done \
    && for package in $glibc_packages; do \
        dpkg --compare-versions "$(dpkg-query -W -f='${Version}' "$package")" ge 2.39-0ubuntu8.13 || exit 1; \
    done \
    && for package in $shadow_packages; do \
        dpkg --compare-versions "$(dpkg-query -W -f='${Version}' "$package")" ge '1:4.13+dfsg1-4ubuntu3.4' || exit 1; \
    done \
    && LC_ALL=C apt-get --simulate purge gstreamer1.0-plugins-bad libgstreamer-plugins-bad1.0-0 > /tmp/lake-pass-purge-plan \
    && cat /tmp/lake-pass-purge-plan \
    && awk '/^Inst / { exit 1 } /^(Remv|Purg) / { if ($2 != "gstreamer1.0-plugins-bad" && $2 != "libgstreamer-plugins-bad1.0-0") exit 1 }' /tmp/lake-pass-purge-plan \
    && apt-get --yes --no-auto-remove purge gstreamer1.0-plugins-bad libgstreamer-plugins-bad1.0-0 \
    && python -m pip install --no-cache-dir --only-binary=:all: --require-hashes --requirement /tmp/lake-pass-actions-requirements.txt \
    && python -m pip check \
    && python -m pip uninstall --yes virtualenv python-discovery filelock msgpack setuptools \
    && python -m pip check \
    && python -m pip uninstall --yes pip \
    && rm /tmp/lake-pass-actions-requirements.txt /tmp/lake-pass-purge-plan /tmp/lake-pass-security-plan \
    && rm -rf /root/.cache /home/pwuser/.cache /var/lib/apt/lists/* \
    && mkdir -p /appdata \
    && chown -R pwuser:pwuser /app /appdata
COPY actions/src/lake_pass_actions /usr/local/lib/python3.12/dist-packages/lake_pass_actions
COPY actions/src/buntzen_actions /usr/local/lib/python3.12/dist-packages/buntzen_actions
COPY --from=go-build /out/lake-pass-bot /usr/local/bin/lake-pass-bot
# Preserve existing operator commands during the rename.
RUN ln -s lake-pass-bot /usr/local/bin/buntzen

USER pwuser
EXPOSE 8080
VOLUME ["/appdata"]

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/healthz', timeout=3).read()"]

ENTRYPOINT ["/usr/local/bin/lake-pass-bot"]
CMD ["serve"]
