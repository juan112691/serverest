# Suite de Pruebas Automatizadas - API de Usuarios ServeRest

Este proyecto contiene el marco de automatización para validar los endpoints del módulo de `/usuarios` utilizando **Karate DSL**.

## Requisitos del Sistema

* Java JDK 17 o superior.
* Apache Maven 3.6+.

## Estrategia de Automatización y Arquitectura

El diseño sigue una estructura modular orientada a servicios para mantener los escenarios legibles y fáciles de mantener:

- **Generación de Datos Dinámicos:** Los datos para el cuerpo de las peticiones se generan dinámicamente desde `utilidades.js` mediante la combinación de timestamps y números aleatorios, evitando colisiones de datos en ejecuciones continuas.
- **Reutilización de Escenarios:** Se utiliza la etiqueta `@CrearHelper` para evitar duplicación de código en pruebas que requieren crear un usuario antes de probar la consulta, actualización o eliminación.
- **Aserciones Robustas:** Incluye validaciones de código de estado HTTP, coincidencia estricta de mensajes de respuesta y verificación de tipos de datos en esquemas JSON (`#string`, `#number`, `#array`).

## Instrucciones de Ejecución

### Ejecutar todas las pruebas
```bash
mvn clean test