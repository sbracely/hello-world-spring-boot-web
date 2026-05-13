ARG BASE_IMAGE=eclipse-temurin:25-jre-jammy
FROM ${BASE_IMAGE}

WORKDIR /app

RUN groupadd --system app \
    && useradd --system --gid app --create-home --home-dir /home/app app

# Reuse the jar built by Maven on the host.
COPY --chown=app:app target/hello-world-spring-boot-web-*.jar /app/app.jar

EXPOSE 8080

USER app

ENTRYPOINT ["java", "-jar", "/app/app.jar"]

