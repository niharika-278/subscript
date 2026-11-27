# ---- Stage 1: build the jar with Maven ---------------------------------
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Copy the pom first so dependency download is cached between deploys
COPY pom.xml .
RUN mvn -q -DskipTests dependency:go-offline

COPY src ./src
RUN mvn -q -DskipTests package

# ---- Stage 2: slim runtime image ---------------------------------------
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/subscript-backend-1.0.0.jar app.jar

# The cloud profile runs on embedded H2 - no external database needed.
ENV SPRING_PROFILES_ACTIVE=cloud
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
