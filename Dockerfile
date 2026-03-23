FROM node:20-alpine

ARG PROJECT_DIR=kdesign-main
WORKDIR /workspace/${PROJECT_DIR}

# Install minimal utilities we often need when debugging remotely
RUN apk add --no-cache bash curl git

# Copy package manifest first for better Docker layer caching
COPY ${PROJECT_DIR}/package*.json* ./

# Install dependencies only when package manifests exist
RUN if [ -f package.json ]; then npm install; fi

# Copy the rest of the project
COPY ${PROJECT_DIR}/ ./

# Default app port (override in compose/env)
EXPOSE 8000

# Safe fallback command (replace in docker-compose.yml for your project)
CMD ["sh", "-c", "if [ -f package.json ]; then npm start; else echo 'No package.json found. Set your own command in docker-compose.yml'; tail -f /dev/null; fi"]
