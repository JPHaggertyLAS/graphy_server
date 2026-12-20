# Stage 1: Install application dependencies
FROM node:24-alpine AS builder

WORKDIR /app

COPY package.json ./

RUN npm install --omit=dev

# Stage 2: Create secure runtime image
FROM node:24-alpine

WORKDIR /app

# Upgrade Alpine packages
RUN apk upgrade --no-cache

# Copy application dependencies from builder
COPY --from=builder /app/node_modules ./node_modules

# Copy application files
COPY graphserver.js ./
COPY UScities.json ./
COPY package.json ./

# Remove unnecessary npm and Corepack tooling
RUN rm -rf /usr/local/lib/node_modules/npm \
    /usr/local/lib/node_modules/corepack \
    /usr/local/bin/npm \
    /usr/local/bin/npx \
    /usr/local/bin/corepack

ENV NODE_ENV=production

EXPOSE 4000

CMD ["node", "graphserver.js"]
