FROM node:20-alpine

WORKDIR /app

# Copy package manifests first to install dependencies
COPY backend/package*.json backend/
COPY frontend/package*.json frontend/

# Install backend and frontend dependencies
RUN cd backend && npm install
RUN cd frontend && npm install

# Copy source code
COPY backend backend
COPY frontend frontend

# Build the React app
RUN cd frontend && npm run build

# Start the backend server
WORKDIR /app/backend
ENV NODE_ENV=production
EXPOSE 5000
CMD ["node", "server.js"]
