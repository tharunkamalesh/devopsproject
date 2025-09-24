# Use Node.js 20 as base image
FROM node:20

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies using legacy peer deps
RUN npm install --legacy-peer-deps

# Copy the rest of the project
COPY . .

# Build the Next.js app
RUN npm run build --legacy-peer-deps

# Expose port
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
