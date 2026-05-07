FROM gradle:jdk21 AS build
WORKDIR /app

COPY build.gradle settings.gradle gradlew ./
COPY gradle ./gradle
COPY src ./src

RUN ./gradlew build -x test

FROM eclipse-temurin:21-jre
WORKDIR /app

COPY --from=build /app/build/libs/eureka-server-0.0.1-SNAPSHOT.jar eureka-server.jar
EXPOSE 8080
CMD [ "java", "-jar", "eureka-server.jar" ] 