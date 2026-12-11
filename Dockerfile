FROM eclipse-temurin:17-jre

WORKDIR /app

# Store the H2 database in /app/data so it can be persisted with a Docker volume.
RUN mkdir -p /app/data

COPY target/student-sis-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
