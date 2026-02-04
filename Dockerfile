# Use an ARM64-compatible base image
FROM --platform=linux/arm64 node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install --only=production

COPY . .

EXPOSE 3000
CMD ["node", "app.js"]
