FROM node:20-alpine
RUN apk add --no-cache unzip ca-certificates
WORKDIR /app
COPY package.json server.js setup.js ./
RUN node setup.js
EXPOSE 3000
CMD ["node", "server.js"]
