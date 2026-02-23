FROM node:22-alpine3.20

RUN npm install -g @nestjs/cli

WORKDIR /app/project

RUN chown node:node /app/project

USER node

CMD ["npm", "run", "start:dev"]
