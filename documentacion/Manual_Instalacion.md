# Manual de instalación y reproducción

## 1. Requisitos previos

- Docker.
- Docker Compose V2.
- Power BI Desktop.
- pgAdmin 4 (opcional).
- Cliente OpenSSH para conexiones remotas.
- Cuenta AWS, únicamente para el despliegue en la nube.

## 2. Descargar el proyecto

Descargar o clonar el repositorio GitHub.

```bash
git clone https://github.com/barbara1011/tp-final-pyme.git
cd tp-final-pyme
```

## 3. Configurar las variables de entorno

Crear una copia del archivo `.env.example` con el nombre `.env`.

Configurar las siguientes variables:

```ini
POSTGRES_DB=pyme_ropa
POSTGRES_USER=postgres
POSTGRES_PASSWORD=CONTRASENA_ELEGIDA
```

Establecer una contraseña segura y mantener este archivo fuera del repositorio público.

## 4. Desplegar PostgreSQL

Desde la carpeta principal del proyecto, ejecutar:

```bash
docker compose up -d
```

Verificar el estado del contenedor:

```bash
docker compose ps
```

El contenedor debe presentar el estado healthy.

## 5. Restaurar la base de datos

Utilizar el respaldo disponible en la carpeta backups.

Desde una terminal Bash de Linux:

```bash
docker compose exec -T postgres pg_restore -U postgres -d pyme_ropa --no-owner --no-privileges --single-transaction < backups/pyme_ropa_final.backup
```

En Windows también puede utilizarse la función Restore de pgAdmin, seleccionando el respaldo en formato Custom.

La restauración debe realizarse sobre una base de datos vacía.

Como alternativa, puede utilizarse la exportación SQL disponible en la carpeta sql.

## 6. Validar la base de datos

Ingresar a PostgreSQL:

```bash
docker compose exec postgres psql -U postgres -d pyme_ropa
```

Ejecutar:

```sql
SELECT table_schema, COUNT(*) AS cantidad_tablas
FROM information_schema.tables
WHERE table_schema IN ('public', 'staging', 'dw')
AND table_type = 'BASE TABLE'
GROUP BY table_schema
ORDER BY table_schema;
```

Resultados esperados:

| Esquema | Tablas |
|---|---:|
| dw | 9 |
| public | 19 |
| staging | 9 |
| Total | 37 |

Para realizar controles adicionales, utilizar el archivo `sql/04_validaciones.sql`.

## 7. Crear el usuario de lectura

Ejecutar las siguientes instrucciones dentro de PostgreSQL:

```sql
CREATE ROLE powerbi_lector WITH LOGIN;

GRANT CONNECT ON DATABASE pyme_ropa
TO powerbi_lector;

GRANT USAGE ON SCHEMA dw
TO powerbi_lector;

GRANT SELECT ON ALL TABLES IN SCHEMA dw
TO powerbi_lector;

ALTER DEFAULT PRIVILEGES IN SCHEMA dw
GRANT SELECT ON TABLES TO powerbi_lector;
```

Asignar una contraseña mediante:

```sql
\password powerbi_lector
```

Salir de PostgreSQL:

```sql
\q
```

## 8. Despliegue en AWS

Para reproducir el entorno remoto, utilizar una instancia EC2 con las siguientes características:

- Amazon Linux 2023.
- Tipo de instancia t3.micro.
- Docker.
- Docker Compose.
- Acceso mediante SSH.

Transferir los archivos del proyecto al servidor y repetir los pasos de configuración, despliegue y restauración.

La utilización de AWS está sujeta a las condiciones y créditos disponibles de cada cuenta.

## 9. Establecer el túnel SSH

Desde PowerShell en Windows:

```powershell
ssh -i "RUTA_CLAVE.pem" -N -o ExitOnForwardFailure=yes -L 127.0.0.1:5434:127.0.0.1:5432 ec2-user@IP_PUBLICA_AWS
```

Reemplazar la ruta de la clave y la dirección IP por los valores correspondientes a la instancia.

Mantener abierta la terminal durante la conexión.

## 10. Configurar Power BI

Abrir el archivo disponible en la carpeta powerbi.

Para el despliegue remoto:

| Parámetro | Valor |
|---|---|
| Servidor | 127.0.0.1:5434 |
| Base de datos | pyme_ropa |
| Usuario | powerbi_lector |
| Contraseña | Contraseña definida durante la instalación |

Para una instalación local sin túnel SSH, utilizar el puerto publicado por Docker Compose, normalmente 5432, siempre que esté disponible.

Cambiar el origen de datos si corresponde y actualizar el informe.

## 11. Verificar los resultados

| Indicador | Resultado esperado |
|---|---:|
| Líneas de venta | 8.956 |
| Tickets | 2.983 |
| Unidades vendidas | 9.835 |
| Ventas totales | $318.391.771,84 |
| Costo total | $129.072.050,84 |
| Margen bruto | $189.319.721,00 |
| Margen porcentual | 59,46 % |
| Clientes activos | 427 |

## 12. Detener los servicios

Para detener el contenedor sin eliminar los datos:

```bash
docker compose stop
```

Para volver a iniciarlo:

```bash
docker compose start
```

En AWS, detener también la instancia EC2 cuando no sea necesaria para reducir el consumo de recursos.
