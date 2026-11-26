# --- Build stage (has Maven + JDK) ---
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B -DskipTests=false package
# --- Runtime stage (just JRE) ---
FROM eclipse-temurin:17-jre AS runtime
WORKDIR /app
# copy only the output jar
COPY --from=build /app/target/*.jar /app/app.jar
ENTRYPOINT ["java","-cp","/app/app.jar","com.example.cicd.App"]