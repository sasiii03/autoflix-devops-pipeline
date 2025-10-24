# Base image
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY target/autoflix.jar autoflix.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "autoflix.jar"]
