FROM node:alpine
WORKDIR /app
RUN npm install -g json-server
COPY doctors.json .
EXPOSE 3000
CMD ["json-server", "--watch", "doctors.json", "--port", "3000", "--host", "0.0.0.0"]