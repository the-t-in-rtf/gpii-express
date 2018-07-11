FROM node:10-alpine

# Switch to regular user
USER node

# Install npm dependencies
COPY --chown=node package.json /app/package.json
WORKDIR /app
RUN npm install

# Copy source
COPY --chown=node . /app
