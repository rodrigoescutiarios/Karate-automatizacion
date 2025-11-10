# 🚀 Framework de Automatización con Karate

Framework de automatización de pruebas de APIs desarrollado con **Karate 1.4.1** y **Java**, implementando **BDD** (Behavior Driven Development). Incluye **generación automática de reportes HTML profesionales** y **ejecución por tags** para validaciones positivas y negativas de los endpoints de https://jsonplaceholder.typicode.com/posts.

## 📋 Requisitos Previos

- **Java 11 o superior**
- **Maven**
- **Visual Studio Code** (recomendado) o cualquier IDE compatible con Java

## 🔧 Instalación

### 1. Clonar el repositorio
```bash
git clone https://github.com/rodrigoescutiarios/Karate-automatizacion.git
cd Karate-Framework
```

### 2. Instalar dependencias
```bash
mvn clean install
```

## 🏗️ Estructura del Proyecto

```
Karate-Framework/
├── src/
│   └── test/
│       ├── java/
│       │   └── runners/         # Runners de Karate para ejecutar tests
│       │       ├── PostsRunner.java
│       │       ├── TaggedRunner.java
│       │       └── NegativeTaggedRunner.java
│       └── resources/
│           └── features/        # Archivos .feature con escenarios BDD
│               └── Posts.feature
├── target/
│   └── karate-reports/         # Reportes HTML generados automáticamente
├── pom.xml                      # Dependencias y configuración Maven
└── README.md                    # Esta documentación
```

## 📁 Descripción de Archivos Principales

### **pom.xml**
Configuración Maven con Karate 1.4.1 como dependencia principal.

### **src/test/resources/features/Posts.feature**
Escenarios BDD en español para validar los endpoints de la API (GET, POST, PUT, PATCH, DELETE).
Incluye tags: `@positive`, `@negative`, `@api`, `@posts`.

### **src/test/java/runners/**
Clases Java para ejecutar los tests con diferentes configuraciones:
- **PostsRunner.java**: Ejecuta todos los escenarios del feature Posts
- **TaggedRunner.java**: Ejecuta solo escenarios con tag `@positive`
- **NegativeTaggedRunner.java**: Ejecuta solo escenarios con tag `@negative`

### **target/karate-reports/**
Carpeta donde Karate genera automáticamente los reportes HTML profesionales después de cada ejecución.

## ▶️ Ejecución de Pruebas

### **Ejecutar todas las pruebas**
```bash
mvn clean test
```

### **Ejecutar solo escenarios con tag @positive**
```bash
mvn clean test -Dtest=TaggedRunner
```

### **Ejecutar solo escenarios con tag @negative**
```bash
mvn clean test -Dtest=NegativeTaggedRunner
```

### **Ejecutar un runner específico**
```bash
mvn clean test -Dtest=PostsRunner
```

## 📊 Reportes

### **Reportes Karate (Generados Automáticamente)**

Después de cada ejecución de pruebas con `mvn clean test`, Karate genera **reportes HTML profesionales y bonitos** automáticamente:

- **Reporte Principal**: `target/karate-reports/karate-summary.html`
  - Vista general de todas las pruebas ejecutadas
  - Estadísticas de éxito/fallo
  - Tiempo de ejecución
  - Gráficos interactivos

- **Reporte por Feature**: `target/karate-reports/features.Posts.html`
  - Detalle de cada escenario ejecutado
  - Request/Response completos
  - Logs de cada paso
  - Capturas de errores

- **Timeline de Ejecución**: `target/karate-reports/karate-timeline.html`
  - Vista temporal de la ejecución
  - Análisis de performance

- **Reportes por Tags**: `target/karate-reports/karate-tags.html`
  - Agrupación por tags (@positive, @negative, etc.)

### **Cómo Ver los Reportes**

1. Ejecuta las pruebas: `mvn clean test`
2. Abre el archivo `target/karate-reports/karate-summary.html` en tu navegador
3. ¡Disfruta de un reporte HTML profesional, bonito e interactivo!

## 🧪 Casos de Prueba Disponibles

El framework incluye **9 escenarios** (positivos y negativos) para validar los endpoints de Posts:

| Test ID | Método | Descripción | Tag |
|---------|--------|-------------|-----|
| TC02    | GET    | Obtener post inexistente (404) | @negative |
| TC03    | POST   | Crear post exitoso (201 Created) | @positive |
| TC04    | POST   | Crear post con datos vacíos (400/422) | @negative |
| TC05    | PUT    | Actualizar post existente (200 OK) | @positive |
| TC06    | PUT    | Actualizar post inexistente (404) | @negative |
| TC07    | PATCH  | Modificar título de un post (200 OK) | @positive |
| TC08    | PATCH  | Modificar post inexistente (404) | @negative |
| TC09    | DELETE | Eliminar post existente (200 OK) | @positive |
| TC10    | DELETE | Eliminar post inexistente (404) | @negative |

**Todos los escenarios están en:** `src/test/resources/features/Posts.feature`

## 📝 Agregar Nuevos Tests

1. **Editar el archivo** `src/test/resources/features/Posts.feature`
2. **Agregar un nuevo escenario** usando sintaxis Gherkin en español
3. **Agregar tags apropiados**: `@positive`, `@negative`, `@api`
4. **Ejecutar las pruebas**: `mvn clean test`

Ejemplo de escenario:
```gherkin
@positive @api
Scenario: TC11 - Obtener un post específico (200 OK)
  Given path '/posts/1'
  When method GET
  Then status 200
  And match response.id == 1
```

## 💡 Tips y Mejores Prácticas

- Usar **tags** para organizar y ejecutar grupos de tests (`@positive`, `@negative`)
- Mantener los escenarios **simples y descriptivos**
- Validar tanto **respuestas exitosas** como **errores esperados**
- Los reportes HTML se generan **automáticamente** en cada ejecución
- Usar Karate para APIs, **no se necesita Page Object Model** (Karate ya tiene todo integrado)

## 🚨 Solución de Problemas Comunes

### **Errores en el archivo .feature en VS Code**
- **Solución**: Son solo errores visuales del editor, los tests funcionan correctamente
- **Alternativa**: Recargar VS Code con `Ctrl + Shift + P` → "Developer: Reload Window"
- **O instalar**: Extensión "Cucumber (Gherkin) Full Support"

### **Error de dependencias**
```bash
mvn clean install
```

### **Reportes no se generan**
- Verificar que existe la carpeta `target/karate-reports/` después de ejecutar tests
- Los reportes se generan **solo después de ejecutar** `mvn clean test`

### **Tests no ejecutan**
- Verificar Java 11+ instalado: `java -version`
- Verificar Maven instalado: `mvn -version`

## 📦 Scripts Útiles

### **Ver reporte en el navegador**
```bash
start target\karate-reports\karate-summary.html
```

### **Limpiar archivos compilados**
```bash
mvn clean
```

### **Ejecutar tests con más detalle (debug)**
```bash
mvn clean test -X
```

## 🤝 Contribución

1. Crear una rama para tu feature:
```bash
git checkout -b feature/nueva-funcionalidad
```
2. Commit de tus cambios:
```bash
git commit -m 'feat: Agregar nueva funcionalidad'
```
3. Push a la rama:
```bash
git push origin feature/nueva-funcionalidad
```
4. Crear un Pull Request

## 📧 Soporte

Para preguntas o problemas, contactar:
- 📧 Email: rodrigoingsis@gmail.com

## 📄 Licencia

Este proyecto es de uso interno de la empresa. Todos los derechos reservados.

---

<p align="center">
  <b>Desarrollado con ❤️ por Jose Rodrigo Escutia Rios</b>
</p>

<p align="center">
  <i>Framework Version: 1.0.0 | Última actualización: 2025</i>
</p>
