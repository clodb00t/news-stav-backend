FROM node:20-slim

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .

# Ensure data files exist with correct permissions
RUN touch news.json sources.json settings.json && chmod 666 news.json sources.json settings.json

EXPOSE 3000

CMD ["node", "server.js"]
