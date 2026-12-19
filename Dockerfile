# Etapa 1: compilar o jar com Maven
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -Dmaven.test.skip=true

# Etapa 2: imagem final, só com o Java e o jar
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/BattleshipGamePlayer-2.0.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
