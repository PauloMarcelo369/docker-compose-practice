FROM node:20.3.0-alpine3.18
WORKDIR /app
ENV MONGODB=meu-mongo-db
EXPOSE 3000
COPY ./package.json .
COPY ./package-lock.json .
RUN npm install
COPY . .
ENTRYPOINT [ "node" ]
CMD [ "app.js" ]