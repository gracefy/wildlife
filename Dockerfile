FROM node:18

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
COPY package*.json ./

RUN npm install --omit=dev

# Bundle app source
COPY . .

# Define the command to run the app
CMD [ "npm", "start" ]