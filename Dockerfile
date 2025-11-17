# Step 1: Build stage
FROM node:20 AS build-stage

WORKDIR /app

RUN apt-get update && apt-get install -y git

RUN git clone https://github.com/Hasritha-R/travel-frontend.git .

WORKDIR /app

RUN npm install
RUN npm run build

# Step 2: NGINX Stage
FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY --from=build-stage /app/dist/ /usr/share/nginx/html/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
