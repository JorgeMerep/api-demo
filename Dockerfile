# PRUEBA GATEKEEPER: imagen base obsoleta para validar el bloqueo de Trivy.
# Esta versión temporal utiliza Node.js 14 sobre Debian Buster (EOL).
# Restaurar Node 24 después de completar la demostración.

# ETAPA 1: Builder
FROM node:14-buster-slim AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install --only=production

COPY index.js ./index.js

# ETAPA 2: Runtime productivo
FROM node:14-buster-slim AS runtime
WORKDIR /app

ENV NODE_ENV=production

COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/index.js ./index.js

RUN rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx

EXPOSE 3000
CMD ["node", "index.js"]
