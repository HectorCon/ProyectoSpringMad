# Usar una imagen base más moderna y disponible
FROM eclipse-temurin:17-jdk-jammy AS build

WORKDIR /app

# Copiar archivos de Maven
COPY mvnw .
COPY mvnw.cmd .
COPY .mvn .mvn
COPY pom.xml .

# Dar permisos de ejecución al wrapper de Maven (para sistemas Unix)
RUN chmod +x ./mvnw

# Descargar dependencias
RUN ./mvnw dependency:go-offline -B

# Copiar código fuente
COPY src ./src

# Compilar la aplicación
RUN ./mvnw clean package -DskipTests

# Fase de ejecución - imagen más ligera
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

# Copiar el JAR compilado desde la fase de build
COPY --from=build /app/target/demo-0.0.1-SNAPSHOT.jar app.jar

# Crear un usuario no-root para mayor seguridad
RUN addgroup --system spring && adduser --system spring --ingroup spring
USER spring:spring

# Exponer puerto
EXPOSE 8080

# Variables de entorno para optimización de JVM
ENV JAVA_OPTS="-Xmx512m -Xms256m"

# Ejecutar la aplicación
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]