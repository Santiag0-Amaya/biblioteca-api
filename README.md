# Biblioteca API

API REST de gestion de biblioteca desarrollada con Spring Boot 3 y Java 17.

## Demo rapida

La configuracion por defecto usa una base H2 en memoria. No requiere MySQL ni ninguna otra configuracion.

### Con Docker (recomendado)

Requisitos: Docker Desktop.

```bash
docker compose up --build
```

### Sin Docker

Requisitos: Java 17.

Windows:

```powershell
.\mvnw.cmd spring-boot:run
```

Linux/macOS:

```bash
./mvnw spring-boot:run
```

Luego abrir:

- Demo web: http://localhost:8080/
- API de libros: http://localhost:8080/api/books
- API de usuarios: http://localhost:8080/api/users
- API de prestamos: http://localhost:8080/api/loans
- Consola H2: http://localhost:8080/h2-console

La demo web incluye dos modos:

- **Empleado:** registra usuarios y libros, crea prestamos directos, aprueba o rechaza solicitudes y registra devoluciones.
- **Cliente:** se registra, consulta el catalogo disponible y envia solicitudes de prestamo.

La interfaz de demostracion no implementa autenticacion ni permisos reales. Identifica a los usuarios por DNI/seleccion para facilitar la prueba.

La consola H2 usa:

- JDBC URL: `jdbc:h2:mem:biblioteca-demo`
- Usuario: `sa`
- Clave: vacia

Los datos de demostracion se cargan al iniciar y se reinician al detener la aplicacion.

## Ejecutar pruebas

Windows:

```powershell
.\mvnw.cmd test
```

Linux/macOS:

```bash
./mvnw test
```

## Endpoints principales

| Recurso | Listar | Crear | Actualizar | Eliminar |
| --- | --- | --- | --- | --- |
| Libros | `GET /api/books` | `POST /api/books` | `PUT /api/books/{id}` | `DELETE /api/books/{id}` |
| Usuarios | `GET /api/users` | `POST /api/users` | `PUT /api/users/{id}` | `DELETE /api/users/{id}` |
| Prestamos | `GET /api/loans` | `POST /api/loans` | `PUT /api/loans/{id}` | `DELETE /api/loans/{id}` |

Ejemplo de prestamo:

```json
POST /api/loans
{
  "userId": 1,
  "bookId": 1,
  "expectedReturnDate": "2026-12-31"
}
```

Solicitar un prestamo como cliente:

```json
POST /api/loans/request
{
  "userId": 1,
  "bookId": 1,
  "expectedReturnDate": "2026-12-31"
}
```

El empleado puede aprobar o rechazar la solicitud con `PUT /api/loans/{id}/approve` y
`PUT /api/loans/{id}/reject`.

## Perfil MySQL

El proyecto incluye `application-mysql.properties`. Configure estas variables y active el perfil `mysql`:

- `MYSQL_HOST`
- `MYSQL_DATABASE`
- `MYSQL_USER`
- `MYSQL_PASSWORD`

Ejemplo:

```bash
./mvnw spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=mysql"
```
