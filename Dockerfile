FROM node:22-bookworm-slim
WORKDIR /app
COPY membership-app/package*.json ./membership-app/
RUN cd membership-app && npm install
COPY agreements ./agreements
COPY membership-app ./membership-app
WORKDIR /app/membership-app
RUN npm test
ENV HOST=0.0.0.0
CMD ["npm", "start"]
