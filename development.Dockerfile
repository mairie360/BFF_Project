FROM node:26.15.0-alpine@sha256:86e5f875d14818ce8131f24a3e8936c20694140045b8f03b645e60534852424e

# Installation de curl pour le healthcheck Docker
RUN apk add --no-cache curl

WORKDIR /app

# On copie les fichiers de définition en premier pour le cache Docker
COPY package*.json tsconfig.json ./

# Installation complète (avec devDependencies).
# Les identifiants GitHub Packages ne sont disponibles que pendant cette étape.
RUN --mount=type=secret,id=npmrc,target=/app/.npmrc,required=true \
    --mount=type=secret,id=npm_token,env=NODE_AUTH_TOKEN,required=true \
    npm ci

# On copie le reste du code source
COPY . .

RUN chown -R node:node /app
USER node

CMD ["npm", "run", "start"]
