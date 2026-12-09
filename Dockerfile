# ETAPA 1: Builder
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .

# ETAPA 2: Runtime productivo liviano
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY --from=builder /app/index.js ./index.js
EXPOSE 3000
CMD ["node", "index.js"]
