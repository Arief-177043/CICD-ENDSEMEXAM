# Step 1: Build frontend
FROM node:18 AS build
WORKDIR /app

# Install deps
COPY package*.json ./
RUN npm install

# Copy source & build
COPY . .
RUN npm run build

# Step 2: Serve using Nginx
FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
# (if React, replace /dist with /build)

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
