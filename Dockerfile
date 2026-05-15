
# 1. Build React frontend
FROM node:20-alpine AS client-build

WORKDIR /app/client

COPY client/package*.json ./
RUN npm install

COPY client ./
RUN npm run build


# 2. Setup Node backend
FROM node:20-alpine AS api

WORKDIR /app/api

COPY api/package*.json ./
RUN npm install

COPY api ./

# Copy React build into backend 
COPY --from=client-build /app/client/build ./public

# Expose backend port
EXPOSE 5000

# Start api
CMD ["npm", "start"]