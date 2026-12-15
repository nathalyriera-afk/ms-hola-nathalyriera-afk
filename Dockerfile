FROM node:22-alpine

WORKDIR /app

COPY server.js .

ENV PORT=8002

EXPOSE 8002

CMD ["node", "server.js"]
