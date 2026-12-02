# syntax=docker/dockerfile:1.7

# ==========================================
# Stage 1: Builder (Go 1.26 static binary)
# ==========================================
FROM --platform=$BUILDPLATFORM golang:1.26-alpine AS builder

ARG TARGETOS=linux
ARG TARGETARCH=amd64

WORKDIR /app

# 1. Cache Go module downloads separately from source code
COPY go.mod go.sum ./
RUN --mount=type=cache,target=/go/pkg/mod \
    go mod download && go mod verify

# 2. Copy source (main.go, opamp.go, flags/, genproto/) and compile
COPY . .
RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
    go build -trimpath -ldflags="-s -w" -o /out/product-catalog .

# ==========================================
# Stage 2: Runtime (Distroless & Non-Root)
# ==========================================
FROM gcr.io/distroless/static-debian12:nonroot AS runtime

WORKDIR /app

COPY --from=builder --chown=nonroot:nonroot /out/product-catalog /app/product-catalog

# Required by main.go (mustMapEnv); Helm/K8s env vars can still override it
ENV PRODUCT_CATALOG_PORT=8080

# Distroless :nonroot runs as UID/GID 65532
USER nonroot:nonroot

EXPOSE 8080

ENTRYPOINT ["/app/product-catalog"]