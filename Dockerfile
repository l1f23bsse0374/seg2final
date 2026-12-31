
# Stage 1: Build the website using Parcel
FROM node:22-alpine AS builder

# Set working directory
WORKDIR /app

# Copy package files
COPY package.json package*.json .

# Install dependencies
RUN npm ci

# Copy project files
COPY . .

# Build static website using Parcel
RUN npx parcel build "src/index.html" --dist-dir "dist" --public-url "/"

# Stage 2: Serve website using Nginx
FROM nginx:1.27-alpine AS runtime

# Copy Parcel build output to Nginx directory
COPY --from=builder /app/dist /usr/share/nginx/html
