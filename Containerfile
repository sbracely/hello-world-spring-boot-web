ARG BASE_IMAGE=mcr.microsoft.com/openjdk/jdk:25-ubuntu
FROM ${BASE_IMAGE}

WORKDIR /app

# Reuse the jar built by Maven on the host.
COPY target/hello-world-spring-boot-web-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]

