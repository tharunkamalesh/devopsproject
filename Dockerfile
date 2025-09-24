# Use Node.js 20 as base image
FROM node:20

# Set working directory
WORKDIR /app

# Force npm to use legacy peer deps globally
ENV NPM_CONFIG_LEGACY_PEER_DEPS=true

# Copy only package files first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the project
COPY . .

# Build the Next.js app
RUN npm run build

# Expose port 3000
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
