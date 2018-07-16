FROM node:10-alpine

# Switch to regular user
USER node

# Install npm dependencies
COPY --chown=node package.json package-lock.json /app/
WORKDIR /app
RUN npm install

# Copy source
COPY --chown=node . /app
