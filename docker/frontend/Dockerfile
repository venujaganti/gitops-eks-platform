FROM node:22-alpine

ENV NODE_ENV=production
ENV PORT=3000

WORKDIR /app

COPY --chown=10001:10001 server.js .

USER 10001:10001

EXPOSE 3000

CMD ["node", "server.js"]
