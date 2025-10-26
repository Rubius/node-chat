# Use an official Node.js runtime as a parent image.
FROM node:20-alpine

# Set the working directory in the container.
WORKDIR /usr/src/app

# Copy package.json and package-lock.json (if present) to the container.
# This allows npm install to be run before copying the rest of the application,
# leveraging Docker's layer caching for faster builds if dependencies haven't changed.
COPY package*.json ./

# Install application dependencies.
RUN npm install

# Copy the rest of the application source code to the container.
COPY . .

# Expose the port your application listens on.
EXPOSE 3000

# Define the command to run your application when the container starts.
CMD ["node", "server.js"]