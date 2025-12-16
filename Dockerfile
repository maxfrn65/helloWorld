# Stage 1: Build
FROM eclipse-temurin:17-jdk AS build

WORKDIR /app

# Copier les fichiers Maven wrapper et pom.xml d'abord (pour cache des dépendances)
COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .

# Rendre le wrapper exécutable
RUN chmod +x mvnw

# Télécharger les dépendances (cache layer)
RUN ./mvnw dependency:go-offline -B

# Copier le code source
COPY src src

# Build de l'application (sans les tests pour accélérer)
RUN ./mvnw package -DskipTests -B

# Stage 2: Runtime
FROM eclipse-temurin:17-jre

WORKDIR /app

# Créer un utilisateur non-root pour la sécurité
RUN groupadd -r spring && useradd -r -g spring spring
USER spring:spring

# Copier le JAR depuis le stage de build
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]