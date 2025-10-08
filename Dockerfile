# Use OpenJDK 17 image
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app
COPY target/jenkins-docker-java-demo-1.0.0-jar-with-dependencies.jar app.jar

EXPOSE 8080

CMD ["java", "-jar", "app.jar"]
