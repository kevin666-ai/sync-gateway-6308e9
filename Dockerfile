FROM node:20-alpine
RUN apk add --no-cache unzip ca-certificates
WORKDIR /app
COPY package.json server.js setup.js ./
RUN node setup.js
EXPOSE 8080
CMD ["node", "server.js"]
