# Plantilla de Proyecto Full Stack

Plantilla base para proyectos con **NestJS** (backend), **Angular** (frontend) y **PostgreSQL** (base de datos) usando Docker.

## 📋 Requisitos Previos

- Docker
- Docker Compose
- Make

## 🚀 Inicio Rápido

### 1. Inicializar el Proyecto

```bash
make init
```

Este comando creará el archivo `.env` desde `.env.example`. Edita el `.env` con tus configuraciones específicas.

### 2. Levantar los Servicios

```bash
make up
```

Esto levantará:
- **Backend (NestJS)**: http://localhost:3000
- **Frontend (Angular)**: http://localhost:4200
- **PostgreSQL**: localhost:5432

### 3. Crear Proyectos Backend y Frontend

#### Backend (NestJS)

```bash
# Entrar al contenedor backend
make in-backend

# Crear proyecto NestJS
nest new . --skip-git

# Instalar dependencias adicionales (ejemplo: TypeORM + PostgreSQL)
npm install @nestjs/typeorm typeorm pg

# Salir del contenedor
exit
```

#### Frontend (Angular)

```bash
# Entrar al contenedor frontend
make in-frontend

# Crear proyecto Angular (seleccionar las opciones que prefieras)
ng new . --directory . --skip-git

# Salir del contenedor
exit
```

## 📦 Comandos Disponibles

### Gestión de Servicios

```bash
make up              # Levantar todos los servicios
make down            # Detener todos los servicios
make rebuild         # Reconstruir imágenes y levantar
```

### Logs

```bash
make logs            # Ver logs de todos los servicios
make logs-backend    # Ver logs del backend
make logs-frontend   # Ver logs del frontend
make logs-postgres   # Ver logs de PostgreSQL
```

### Acceso a Contenedores

```bash
make in-backend      # Entrar al contenedor backend
make in-frontend     # Entrar al contenedor frontend
```

### Migraciones (TypeORM)

```bash
make migrate         # Ejecutar migraciones pendientes
make revert          # Revertir última migración
```

### Limpieza

```bash
make clean           # Limpiar contenedores, volúmenes y caché
```

## 🗂️ Estructura del Proyecto

```
proyecto-plantilla/
├── src/
│   ├── backend/          # Código del backend (NestJS)
│   └── frontend/         # Código del frontend (Angular)
├── config/
│   └── docker/           # Dockerfiles
│       ├── backend.Dockerfile
│       └── frontend.Dockerfile
├── data/
│   └── postgres/         # Datos de PostgreSQL (gitignored)
├── docker-compose.yml    # Configuración de Docker
├── Makefile              # Comandos automatizados
├── .env.example          # Plantilla de variables de entorno
└── README.md             # Este archivo
```

## ⚙️ Configuración

### Variables de Entorno

Edita el archivo `.env` para configurar:

- **Puertos**: `BACKEND_PORT`, `FRONTEND_PORT`, `POSTGRES_EXTERNAL_PORT`
- **Base de Datos**: `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB`
- **URLs**: `API_URL`

### Conexión a PostgreSQL desde Fuera del Contenedor

```bash
psql -h localhost -p 5432 -U postgres -d app_db
```

Password: (el configurado en `POSTGRES_PASSWORD`)

## 📝 Configuración Inicial del Backend

### 1. Configurar TypeORM (ejemplo)

Crea `src/backend/src/app.module.ts`:

```typescript
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  imports: [
    TypeOrmModule.forRoot({
      type: 'postgres',
      host: process.env.DB_HOST || 'postgres',
      port: 5432,
      username: process.env.POSTGRES_USER,
      password: process.env.POSTGRES_PASSWORD,
      database: process.env.POSTGRES_DB,
      entities: [__dirname + '/**/*.entity{.ts,.js}'],
      synchronize: process.env.NODE_ENV === 'development',
    }),
  ],
})
export class AppModule {}
```

### 2. Configurar Scripts de NPM

Agrega a `src/backend/package.json`:

```json
{
  "scripts": {
    "start:dev": "nest start --watch",
    "typeorm": "typeorm-ts-node-commonjs",
    "typeorm:run": "npm run typeorm migration:run -- -d ./src/config/typeorm.config.ts",
    "typeorm:revert": "npm run typeorm migration:revert -- -d ./src/config/typeorm.config.ts"
  }
}
```

## 🎨 Configuración Inicial del Frontend

### Configurar API URL

Crea `src/frontend/src/environments/environment.ts`:

```typescript
export const environment = {
  production: false,
  apiUrl: 'http://localhost:3000'
};
```

## 🔧 Desarrollo

### Backend

```bash
# Entrar al contenedor
make in-backend

# Modo desarrollo con hot-reload
npm run start:dev
```

### Frontend

```bash
# Entrar al contenedor
make in-frontend

# Modo desarrollo
ng serve --host 0.0.0.0
```

## 🐛 Troubleshooting

### Problemas de Permisos en node_modules

```bash
# Desde la raíz del proyecto
docker compose run --rm --user root backend chown -R node:node /app/project/node_modules
docker compose run --rm --user root frontend chown -R node:node /app/project/node_modules
```

### Recrear Base de Datos

```bash
make clean
rm -rf data/postgres
make up
```

## 📚 Recursos

- [NestJS Documentation](https://docs.nestjs.com/)
- [Angular Documentation](https://angular.io/docs)
- [TypeORM Documentation](https://typeorm.io/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

## 📄 Licencia

Este es un proyecto plantilla de código abierto. Úsalo libremente para tus proyectos.
