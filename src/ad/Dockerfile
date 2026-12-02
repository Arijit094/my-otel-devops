# syntax=docker/dockerfile:1.7

# ==============================================================================
# Stage 1: Build & Package (JDK 21 + Gradle + Protobuf)
# ==============================================================================
FROM eclipse-temurin:21-jdk-jammy AS builder

WORKDIR /workspace/src/ad

# Copy Gradle wrapper and build metadata first to maximize layer caching
COPY src/ad/gradlew src/ad/build.gradle src/ad/settings.gradle src/ad/gradle.lockfile ./
COPY src/ad/gradle ./gradle

RUN chmod +x gradlew

# Pre-fetch Gradle dependencies (uses BuildKit cache mount for fast CI/CD builds)
RUN --mount=type=cache,target=/root/.gradle \
    ./gradlew --no-daemon downloadRepos

# Copy shared protobuf definitions (resolved via ../../pb in build.gradle) and service source
COPY pb /workspace/pb
COPY src/ad/src ./src

# Build the application distribution without running unit tests (run tests in CI stage)
RUN --mount=type=cache,target=/root/.gradle \
    ./gradlew --no-daemon installDist -x test

# Download OpenTelemetry Java Agent matching opentelemetryInstrumentationVersion in build.gradle
ARG OTEL_AGENT_VERSION=2.34.0
ADD --chmod=0644 \
    https://github.com/open-telemetry/opentelemetry-java-instrumentation/releases/download/v${OTEL_AGENT_VERSION}/opentelemetry-javaagent.jar \
    /workspace/opentelemetry-javaagent.jar

# ==============================================================================
# Stage 2: Minimal Non-Root Runtime (Distroless Java 21)
# ==============================================================================
FROM gcr.io/distroless/java21-debian12:nonroot AS runtime

WORKDIR /app

# Copy compiled JARs and OpenTelemetry Java Agent
COPY --from=builder --chown=nonroot:nonroot /workspace/src/ad/build/install/opentelemetry-demo-ad/lib ./lib
COPY --from=builder --chown=nonroot:nonroot /workspace/opentelemetry-javaagent.jar ./opentelemetry-javaagent.jar

# Container-aware JVM memory limits for Kubernetes HPA & Kustomize resource profiles
ENV AD_PORT=8080 \
    JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75.0 -XX:+UseG1GC" \
    OTEL_INSTRUMENTATION_LOG4J_APPENDER_EXPERIMENTAL_MDC_ATTRIBUTES_INCLUDED=true

EXPOSE 8080

# Distroless has no shell; invoke the main class directly on nonroot UID 65532
USER nonroot:nonroot
ENTRYPOINT ["java", "-javaagent:/app/opentelemetry-javaagent.jar", "-cp", "/app/lib/*", "oteldemo.AdService"]