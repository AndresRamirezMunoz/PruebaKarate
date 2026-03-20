# Prueba Karate

Proyecto de automatización de pruebas REST con Karate (JUnit5 + Gradle).

## Descripción

- Nombre del proyecto: `PruebaKarate`
- Grupo (package): `co.com.test`
- Versión: `1.0-SNAPSHOT`
- Motor de pruebas: Karate (`com.intuit.karate:karate-junit5:1.4.1`)
- Reportes: `net.masterthought:cucumber-reporting:5.7.5`
- Utilidades: `commons-io:commons-io:2.11.0`

Este proyecto contiene pruebas de API (features de Karate) y está configurado para ejecutar con Gradle y JUnit 5.

## Requisitos previos

- Java 11+ instalado (`java -version`)
- Gradle (se usa wrapper incluido)
- Conexión a internet para descargar dependencias la primera vez

## Estructura de carpetas

- `src/test/java`: runners o clases Java de prueba
- `src/test/resources`: archivos `.feature` de Karate y archivos de configuración
- `build.gradle`: configuración de dependencias y tareas

## Comandos para ejecutar pruebas

Desde la raíz del proyecto (`d:\Escritorio\Prueba softka\PruebaKarate`):

1. Ejecutar todas las pruebas:

```bash
./gradlew test      # Linux/Mac
gradlew.bat test    # Windows
```

2. Ejecutar pruebas con etiqueta (tag de Karate) (opcional):

```bash
gradlew.bat test -Dkarate.options="--tags @Regression"
```
## Reportes generados

Al ejecutar `test`, Karate genera reportes en:
- `build/karate-reports/`
- `build/reports/tests/test/`
- `target/cucumber-html-reports/`

Abre `build/karate-reports/karate-summary.html` para ver el resumen.

## Tips

- Si quieres filtrar por feature:

```bash
gradlew.bat test -Dkarate.options="classpath:features/mi-feature.feature"
```

- Para ejecutar localmente con un profile/archivo config, añade en tu `karate-config.js` la lógica con `karate.env`.
