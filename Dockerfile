# Stage 1: Build the app
FROM maven:3.9.6-eclipse-temurin-17 AS builder

WORKDIR /app

# Copy project files
COPY . .

# Build the project using Maven (skip tests)
RUN mvn clean package -DskipTests

# Stage 2: Run the app
FROM openjdk:17-jdk-slim

WORKDIR /app

# Copy jar from builder stage
COPY --from=builder /app/target/*.jar app.jar

# Expose port if your app uses one (e.g., 8080)
EXPOSE 8080

# Command to run the app
CMD ["java", "-jar", "app.jar"]
