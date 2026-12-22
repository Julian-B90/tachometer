FROM --platform=$BUILDPLATFORM node:24.22.0-bookworm-slim@sha256:91acba91b842bec0bf7ea6f5e09c644c7ccad72c4996ed9616d861d1c7cd60d4 AS client-builder
WORKDIR /ui

# Install dependencies from lockfile (cached layer)
COPY ui/package.json ui/package-lock.json ./
RUN --mount=type=cache,target=/usr/src/app/.npm \
    npm set cache /usr/src/app/.npm && \
    npm ci --legacy-peer-deps --no-audit --no-fund

# Build static UI
COPY ui ./
ENV NODE_ENV=production
RUN npm run build

# Minimal, non-root runtime image containing only extension assets
FROM gcr.io/distroless/static-debian12:nonroot@sha256:afa5c872c891853ca7fcf1f12c3edb23f7eeef36189728842dd51042ff57f7ab
WORKDIR /
LABEL org.opencontainers.image.title="Tachometer" \
    org.opencontainers.image.description="Extension shows real-time cpu and memory usage of containers" \
    org.opencontainers.image.vendor="julian-b90" \
    com.docker.extension.screenshots='[{"alt":"tachometer", "url":"https://raw.githubusercontent.com/julian-b90/tachometer/main/screenshot.png"}, {"alt":"details view", "url":"https://raw.githubusercontent.com/julian-b90/tachometer/main/screenshot_2.png"}]' \
    com.docker.desktop.extension.api.version="0.4.2" \
    com.docker.desktop.extension.icon="https://raw.githubusercontent.com/julian-b90/tachometer/main/speedometer.png" \
    com.docker.extension.detailed-description="Extension shows real-time cpu and memory usage of containers" \
    com.docker.extension.publisher-url="https://github.com/julian-b90/tachometer" \
    com.docker.extension.additional-urls='[{"title":"Issues","url":"https://github.com/julian-b90/tachometer/issues"}]' \
    com.docker.extension.changelog="<p>V 0.2.8 <br /> <h4>Changed</h4><ul><li>Updated react and react-dom to 19.3.1</li><li>Updated react-router-dom to 7.18.8 (security fixes)</li><li>Updated vite to 8.4.5 (security fix)</li><li>Updated @vitejs/plugin-react to 6.3.1</li><li>Updated recharts to 3.11.3</li><li>Updated TypeScript and type definitions</li><li>Hardened Dockerfile (non-root distroless runtime, base images pinned by digest)</li></ul></p>" \
    com.docker.extension.categories="development,utility-tools"

COPY docker-compose.yaml metadata.json speedometer.svg ./
COPY --from=client-builder /ui/build ./ui
USER nonroot:nonroot
