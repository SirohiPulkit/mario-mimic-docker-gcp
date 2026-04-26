#Build statge
FROM node:18-alpine AS build

#set working directory
WORKDIR /app

#copy packages file
COPY package*.json ./

#install all dependencies
RUN npm ci

#copy source code
COPY . .

# Build the application
RUN npm run build

# Production stage
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy built assets from the build stage
COPY --from=build /app/dist ./dist

# Install a simple HTTP server
RUN npm install -g http-server

# Expose port
EXPOSE 8080

# Start the server
CMD ["http-server", "dist", "-p", "8080", "-c-1"]


