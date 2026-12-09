FROM node:18-alpine
WORKDIR /app
COPY . .
RUN rm -f package-lock.json && npm install --force
EXPOSE 3000
CMD ["node", "server.js"]
