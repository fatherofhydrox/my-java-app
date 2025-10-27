# Start from an official lightweight JDK base image
FROM openjdk:17-jdk-slim

# Set working directory inside container
WORKDIR /app

# Copy source files into the container
COPY src ./src

# Compile Java source code
RUN javac src/Main.java

# Run the compiled program
CMD ["java", "-cp", "src", "Main"]
