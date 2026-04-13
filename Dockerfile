# ==========================================
# ETAPA 1: BUILDER
# ==========================================
FROM node:18-alpine AS builder

WORKDIR /usr/src/app

COPY package*.json ./

# Se agrega el flag para ignorar conflictos de versiones de pares
RUN npm ci --legacy-peer-deps

COPY . .

RUN npm run build

# ==========================================
# ETAPA 2: PRODUCTION
# ==========================================
FROM node:18-alpine AS production

ENV NODE_ENV=production

WORKDIR /usr/src/app

COPY package*.json ./

# Se agrega el flag también aquí y se usa --omit=dev (estándar moderno)
RUN npm ci --omit=dev --legacy-peer-deps && npm cache clean --force

COPY --from=builder /usr/src/app/dist ./dist

EXPOSE 3000

CMD ["node", "dist/main"]