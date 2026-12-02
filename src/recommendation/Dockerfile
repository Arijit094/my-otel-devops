# syntax=docker/dockerfile:1.7

# -----------------------------------------------------------------------------
# Stage 1: Dependency resolution & build (JDK 21)
# Build context MUST be the repository root so ../../pb/demo.proto resolves.
# -----------------------------------------------------------------------------
FROM eclipse-temurin:21-jdk-jammy AS builder

WORKDIR /workspace/src/recommendation

# Copy shared protobuf definitions expected at ../../pb/demo.proto
COPY pb/ /workspace/pb/

# Copy Gradle wrapper & build metadata first for optimal layer caching
COPY src/recommendation/gradle/ ./gradle/
COPY src/recommendation/gradlew \
     src/recommendation/build.gradle \
     src/recommendation/settings.gradle \
     src/recommendation/gradle.lockfile \
     ./

RUN chmod +x ./gradlew

# Download dependencies separately so source edits don't invalidate dependency cache
RUN --mount=type=cache,target=/root/.gradle \
    ./gradlew --no-daemon dependencies --refresh-dependencies

# Copy application source and build the Spring Boot executable JAR
COPY src/recommendation/src/ ./src/

RUN --mount=type=cache,target=/root/.gradle \
    ./gradlew --no-daemon bootJar -x test && \
    mkdir -p /app && \
    find build/libs -maxdepth 1 -type f -name '*.jar' ! -name '*-plain.jar' -exec cp {} /app/app.jar \;

# -----------------------------------------------------------------------------
# Stage 2: Minimal distroless runtime (non-root, no shell/package manager)
# -----------------------------------------------------------------------------
FROM gcr.io/distroless/java21-debian12:nonroot AS runtime

WORKDIR /app

COPY --from=builder --chown=nonroot:nonroot /app/app.jar /app/app.jar

# Document default Spring/gRPC port (override via env in Helm/Kustomize)
EXPOSE 8080

# Non-root UID 65532 enforced by distroless:nonroot
USER nonroot:nonroot

# Container-aware JVM memory & OOM behavior for EKS resource limits
ENTRYPOINT ["java", \
  "-XX:+UseContainerSupport", \
  "-XX:MaxRAMPercentage=75.0", \
  "-XX:+ExitOnOutOfMemoryError", \
  "-jar", "/app/app.jar"]