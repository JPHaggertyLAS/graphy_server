FROM node:24-alpine
WORKDIR /app
RUN apk upgrade --no-cache
COPY package.json ./
RUN npm install --omit=dev
COPY graphserver.js ./
COPY UScities.json ./
EXPOSE 4000
CMD ["node", "graphserver.js"]
