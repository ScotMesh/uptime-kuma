# ScotMesh build: the official 2.5.13 image with the Node.js runtime moved to
# 22.24.0, the December 2026 security release. Upstream's image still ships
# 22.23.5. Node stays on the 22 line, so native modules keep the same ABI
# (NODE_MODULE_VERSION 127) and nothing is rebuilt.
#
#   docker build -f docker/scotmesh-node.dockerfile -t scotmesh/uptime-kuma:2.5.13-node22.24.0 .
#
# Drop this once upstream publishes an image on Node 22.24.0 or later.
ARG KUMA_IMAGE=louislam/uptime-kuma:2.5.13
ARG NODE_IMAGE=node:22.24.0-bookworm-slim

FROM ${NODE_IMAGE} AS node

FROM ${KUMA_IMAGE}
COPY --from=node /usr/local/bin/node /usr/local/bin/node
RUN node -e 'const [a,b]=process.versions.node.split(".").map(Number); if (a!==22||b<24) { console.error("unexpected node", process.version); process.exit(1) }; require("/app/node_modules/@louislam/sqlite3"); console.log("node", process.version, "ok")'
