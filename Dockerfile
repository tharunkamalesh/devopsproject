# Use Node.js 20 as base image
FROM node:20

# Set working directory
WORKDIR /app

# Force npm to ignore peer dependency conflicts
ENV NPM_CONFIG_LEGACY_PEER_DEPS=true

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies (will use legacy peer deps)
RUN npm install

# Copy rest of the project
COPY . .

# Build the Next.js app
RUN npm run build

# Expose port
EXPOSE 3000

# Start app
CMD ["npm", "start"]
