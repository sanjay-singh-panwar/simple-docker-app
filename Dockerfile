# Step 1: Use Node.js LTS image
FROM node:18

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy package.json & package-lock.json
COPY package*.json ./

# Step 4: Install only production dependencies
RUN npm install 

# Step 5: Copy all project files
COPY . .

# Step 6: Expose port 3000 (same as in server.js)
EXPOSE 3000

# Step 7: Start the app
CMD ["npm", "start"]

