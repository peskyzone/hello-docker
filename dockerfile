# Use an official Node.js runtime as the base image
FROM node:18-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package.json (and package-lock.json if exists)
COPY package*.json ./

# Install dependencies (none in your case, but keeps Dockerfile future-proof)
RUN npm install --production

# Copy the rest of the app files
COPY . .

# Expose the port your app runs on
EXPOSE 3000

# Command to run when container starts
CMD ["npm", "start"]
