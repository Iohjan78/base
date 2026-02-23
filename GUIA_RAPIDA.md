# 🚀 Guía Rápida de Inicio

## Paso 1: Inicializar
```bash
make init
# Edita el archivo .env si es necesario
```

## Paso 2: Levantar servicios
```bash
make up
```

## Paso 3: Crear Backend (NestJS)
```bash
make in-backend
nest new . --skip-git
npm install @nestjs/typeorm typeorm pg
exit
```

## Paso 4: Crear Frontend (Angular)
```bash
make in-frontend
ng new . --directory . --skip-git
exit
```

## Paso 5: Iniciar desarrollo

### Backend:
```bash
make in-backend
npm run start:dev
```

### Frontend (en otra terminal):
```bash
make in-frontend
ng serve --host 0.0.0.0
```

## URLs
- Backend: http://localhost:3000
- Frontend: http://localhost:4200
- Postgres: localhost:5432

## Comandos Útiles
```bash
make logs              # Ver logs
make down              # Detener todo
make clean             # Limpiar todo
make logs-backend      # Logs solo backend
make logs-frontend     # Logs solo frontend
```

## ¿Problemas?
```bash
make clean
make rebuild
```
