FROM node:18-alpine

# Create app directory
WORKDIR /app

# Copy only dependency files
COPY package*.json ./

# Install only production dependencies
RUN npm ci --omit=dev

# Copy app source
COPY . .

# Use non-root user (node user exists in base image)
USER node

EXPOSE 3000

CMD ["node", "index.js"]
