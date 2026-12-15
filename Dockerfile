FROM node:22-alpine AS build

WORKDIR /app

COPY package.json  ./
RUN npm ci

COPY tsconfig.json ./
COPY src ./src

RUN npm run build

FROM node:22-alpine AS runtime

WORKDIR /app

COPY --from=build /app/dist ./dist

CMD ["node", "dist/main.js"]
