# Use official Node.js runtime
FROM node:20-alpine

# Set working directory inside container
WORKDIR /app

# Copy package files first (for caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all app source code
COPY . .

# Build the TypeScript code
RUN npm run build

# Expose application port (change if your app uses different port)
EXPOSE 3000

# Start the app
CMD ["node", "dist/main"]