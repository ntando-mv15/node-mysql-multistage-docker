# First stage: Build image

FROM node:18-alpine as build

WORKDIR /app

COPY package.json yarn.lock ./

RUN yarn install 

COPY . .


# Second stage: Production image
FROM node:18-alpine

WORKDIR /app

# Copy only the necessary files from the build stage
COPY --from=build app/package.json ./

COPY --from=build app/src ./src

# Install only production dependencies
RUN yarn install --production

EXPOSE 3000

CMD ["node", "src/index.js"]