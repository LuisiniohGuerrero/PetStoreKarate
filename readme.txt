PRUEBA TÉCNICA - AUTOMATIZACIÓN DE APIS
Framework: Karate DSL + Maven + JUnit5

DESCRIPCIÓN

El presente proyecto automatiza pruebas REST API
sobre la plataforma Swagger PetStore:

https://petstore.swagger.io/

Se implementó el flujo completo solicitado:

1. Añadir una mascota
2. Consultar mascota por ID
3. Actualizar nombre y estado de mascota
4. Consultar mascota por estado

TECNOLOGÍAS UTILIZADAS


- Java JDK 17
- Maven 3.9.x
- Karate DSL 1.4.1
- JUnit 5
- IntelliJ IDEA Community/Ultimate
- Git

REQUISITOS PREVIOS

1. Tener instalado Java 17
2. Tener configurada la variable JAVA_HOME
3. Tener Maven instalado
4. Tener conexión a internet
5. Tener Git instalado (opcional)

VALIDAR INSTALACIONES

Ejecutar:

java -version

mvn -version

CASOS AUTOMATIZADOS

1. Crear mascota (POST /pet)
2. Consultar mascota por ID (GET /pet/{id})
3. Actualizar mascota (PUT /pet)
4. Consultar mascota por status (GET /pet/findByStatus)

EJECUCIÓN DEL PROYECTO

Clonar repositorio:
git clone https://github.com/LuisiniohGuerrero/PetStoreKarate.git

Abrir terminal en la raíz del proyecto y ejecutar:

mvn clean test

REPORTES

Karate genera reportes automáticos en:

target/karate-reports/

Abrir el archivo:

target/karate-reports/karate-summary.html

para visualizar:

- Requests
- Responses
- Evidencias
- Resultados
- Logs
