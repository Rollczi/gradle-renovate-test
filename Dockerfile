FROM eclipse-temurin:17-jdk-alpine@sha256:c4ca466f9ff25bdb4d28ff87199655c027d37b00226469e61d53f5fa11aae873

WORKDIR /app
COPY target/*.jar app.jar

FROM alpine:3.25@sha256:5cae533270ab7301a6d13ec3c452b0c9e5b5072dd042cd66a03b3d870b7ee0f1
COPY --from=0 /app/app.jar .
CMD ["java", "-jar", "app.jar"]
