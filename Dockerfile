# syntax=docker/dockerfile:1
# Service: media-processor
# Owner: team-data
ARG BUILD_DATE
FROM eclipse-temurin:21.0.5_11-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM gcr.io/distroless/java21-debian12
WORKDIR /opt/app
COPY --from=build /src/target/media-processor.jar /opt/app/media-processor.jar
USER nonroot
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/media-processor.jar"]
