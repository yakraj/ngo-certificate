FROM node:18-bullseye

# Install Google Chrome (stable)
RUN apt-get update && apt-get install -y wget gnupg2 && \
    wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | apt-key add - && \
    echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" \
      > /etc/apt/sources.list.d/google-chrome.list && \
    apt-get update && apt-get install -y google-chrome-stable --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /app

# Copy package.json + install dependencies
COPY package*.json ./
RUN npm install

# Copy project files
COPY . .

# Expose port Render will use
EXPOSE 3001

# Start the server
CMD ["node", "server.js"]
