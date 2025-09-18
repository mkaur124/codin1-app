# Use the official Node.js image as base
FROM node:18

# Set working directory inside the container
WORKDIR /kaur_muskanpreet_site

# Copy package.json and package-lock.json first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the project files
COPY . .

# Expose port 7775
EXPOSE 7775

# Start the React app on port 7775
CMD ["npm", "start", "--", "--port", "7775"]
