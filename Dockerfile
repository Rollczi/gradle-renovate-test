FROM eclipse-temurin:17-jdk-alpine@sha256:c4ca466f9ff25bdb4d28ff87199655c027d37b00226469e61d53f5fa11aae873

WORKDIR /app
COPY target/*.jar app.jar

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
COPY --from=0 /app/app.jar .
CMD ["java", "-jar", "app.jar"]
