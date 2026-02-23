FROM node:22-alpine3.20

# Instalar Angular CLI globalmente
RUN npm install -g @angular/cli

WORKDIR /app/project

RUN chown node:node /app/project

USER node

# Mantener el contenedor corriendo
CMD ["ng", "serve", "--host", "0.0.0.0"]
