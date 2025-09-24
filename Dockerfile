# Use Node.js 20 as base image
FROM node:20

# Set legacy peer deps to avoid conflicts
ENV NPM_CONFIG_LEGACY_PEER_DEPS=true

# Set working directory inside container
WORKDIR /app

# Copy only package files first (for caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the project files
COPY . .

# Build the Next.js app
RUN npm run build

# Expose port 3000
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
