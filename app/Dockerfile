
# Stage 1: Build Spring Boot application
FROM gradle:8.10.2-jdk17-alpine AS build

WORKDIR /workspace

# Copy Gradle configuration
COPY build.gradle settings.gradle gradlew ./
COPY gradle ./gradle

# Copy source code
COPY src ./src

# Fix Windows CRLF and build executable JAR
RUN sed -i 's/\r$//' gradlew \
    && chmod +x gradlew \
    && ./gradlew clean bootJar --no-daemon


# Stage 2: Run application
FROM eclipse-temurin:17-jre-alpine AS run

# Create non-root user and group
RUN addgroup -S sonbui && adduser -S sonbui -G sonbui

WORKDIR /app

# Copy JAR from build stage
COPY --from=build --chown=sonbui:sonbui /workspace/build/libs/*.jar /app/app.jar

# Run as non-root user
USER sonbui

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
