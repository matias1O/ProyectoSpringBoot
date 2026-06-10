# Etapa 1: Compilación y Pruebas
FROM maven:3.8.5-openjdk-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
# Ejecuta la compilación y genera los reportes de pruebas
RUN mvn clean package -DskipTests=false

# Etapa 2: Imagen de ejecución liviana
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]