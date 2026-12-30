# Étape 1 : Construction de l'application
FROM maven:3.9.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY . .

RUN chmod +x mvnw

RUN ./mvnw -B clean package -DskipTests

# Étape 2 : Image d'exécution
FROM eclipse-temurin:21-jre

WORKDIR /app

# Créer un utilisateur non-root pour la sécurité
RUN groupadd --system spring && useradd --system --gid spring spring

# Copier le fichier JAR généré
COPY --from=build /app/target/taskmanager-0.0.1-SNAPSHOT.jar app.jar

USER spring

EXPOSE 8081

ENTRYPOINT ["java", "-jar", "app.jar"]
