# ---------- Etapa 1: compilar y probar con Maven y JDK 21 ----------
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Se copia primero el pom.xml para aprovechar la caché de dependencias
COPY pom.xml .
COPY src ./src

# Compila y ejecuta las pruebas JUnit; si una prueba falla, la imagen no se construye
RUN mvn --batch-mode clean test

# ---------- Etapa 2: imagen final liviana, solo con el JRE ----------
FROM eclipse-temurin:21-jre
WORKDIR /app

# Se copian únicamente las clases ya compiladas
COPY --from=build /app/target/classes ./classes

# Ejecuta el programa Factorial
CMD ["java", "-cp", "classes", "edu.laboratorio.Factorial"]