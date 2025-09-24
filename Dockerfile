ENV NPM_CONFIG_LEGACY_PEER_DEPS=true


# Use Node.js 20 as base image
FROM node:20

# Set working directory inside container
WORKDIR /app

# Copy only package files first
COPY package*.json ./

# Install dependencies, ignoring peer dependency conflicts
RUN npm install --legacy-peer-deps

# Copy the rest of the project files
COPY . .

# Build the Next.js app
RUN npm run build --legacy-peer-deps

# Expose port 3000 to host machine
EXPOSE 3000

# Start the Next.js app
CMD ["npm", "start"]
