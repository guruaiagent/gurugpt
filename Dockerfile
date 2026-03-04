# Step 1: Use Node base image
FROM node:18-alpine

# Step 2: Create app directory
WORKDIR /usr/src/app

# Step 3: Copy package.json first
COPY package*.json ./

# Step 4: Install dependencies
RUN npm install

# Step 5: Copy app source
COPY . .

# Step 6: Expose port
EXPOSE 3000

# Step 7: Start application
CMD ["npm", "start"]
