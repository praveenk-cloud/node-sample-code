FROM node:20-alpine

WORKDIR /app 

RUN apt update && apt install nginx httpd
COPY package.json .
COPY app.js .

EXPOSE 3000

CMD ["npm", "start"]
