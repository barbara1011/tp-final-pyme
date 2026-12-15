# Stack tecnológico y arquitectura

## 1. Tecnologías utilizadas

| Componente | Tecnología | Función |
|---|---|---|
| Frontend | Power BI Desktop | Dashboards interactivos y visualización de indicadores. |
| Backend y procesamiento | SQL y ETL | Transformación, integración y validación de datos. |
| Base de datos | PostgreSQL 17.12 | Almacenamiento transaccional y analítico. |
| Hosting | AWS EC2 | Alojamiento de la base de datos en la nube. |
| Sistema operativo | Amazon Linux 2023 | Entorno de ejecución del servidor. |
| Contenedorización | Docker y Docker Compose | Despliegue de PostgreSQL. |
| Extracción de datos | DAX Studio | Extracción y exportación de datos. |
| Administración | pgAdmin 4 | Gestión y consultas SQL. |
| Indicadores | DAX | Cálculo de indicadores comerciales. |
| Conexión de datos | Power Query | Integración entre PostgreSQL y Power BI. |
| Comunicación segura | SSH | Conexión remota cifrada. |
| Control de versiones | GitHub | Código, documentación y evidencias. |

## 2. Arquitectura de la solución

La solución se organiza en cinco etapas:

1. Extracción de los datos de origen mediante DAX Studio.
2. Preparación de los datos en el esquema staging.
3. Reconstrucción del modelo transaccional OLTP y construcción del Data Warehouse mediante SQL.
4. Migración de PostgreSQL a AWS EC2 mediante un respaldo de la base de datos y despliegue con Docker.
5. Conexión remota y visualización de los indicadores comerciales mediante Power BI.

## 3. Infraestructura

- Instancia AWS EC2 t3.micro.
- Región de São Paulo.
- Amazon Linux 2023.
- PostgreSQL ejecutado en un contenedor Docker.
- Almacenamiento persistente.
- 37 tablas distribuidas en tres esquemas.
- Conexión remota mediante túnel SSH.
- Usuario de lectura para Power BI.

## 4. Capa de presentación

Power BI Desktop proporciona cuatro dashboards interactivos:

- Resumen ejecutivo.
- Análisis de ventas y productos.
- Análisis de clientes.
- Objetivos comerciales.

## 5. Seguridad

La base de datos utiliza un usuario con permisos de lectura para las consultas analíticas, conexión cifrada mediante SSH y almacenamiento persistente. 

## 6. Diagrama de arquitectura

```mermaid
flowchart TD
    A[Datos de origen] --> B[DAX Studio y CSV]

    subgraph LOCAL["Desarrollo local - PostgreSQL"]
        C[Staging - 9 tablas]
        D[OLTP - 19 tablas]
        E[OLAP - 9 tablas]
        C -->|Transformacion SQL| D
        D -->|ETL| E
    end

    B --> C
    E --> F[Backup PostgreSQL]

    subgraph AWS["AWS EC2 - Amazon Linux 2023"]
        subgraph Docker["Docker y Docker Compose"]
            G[PostgreSQL - pyme_ropa]
            G --- H[Volumen persistente]
        end
    end

    F -->|Migracion| G
    G <-->|Tunel SSH| I[pgAdmin 4]
    G -->|Tunel SSH| J[Power BI Desktop]

    J --> K[Resumen ejecutivo]
    J --> L[Ventas y productos]
    J --> M[Clientes]
    J --> N[Objetivos comerciales]
```
## Publicación del informe en internet

```mermaid
flowchart TD
    A["PostgreSQL en AWS EC2"] -->|Tunel SSH| B["Power BI Desktop"]
    B -->|Publicacion| C["Power BI Service"]
    C -->|Autenticacion y permisos| D["Usuarios finales"]
    B --> E["Archivo PBIX en GitHub"]
```

El informe fue publicado correctamente en Power BI Service.
El acceso de terceros depende de los permisos y licencias
disponibles en la organización.

```
