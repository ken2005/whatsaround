FROM php:8.2-cli
RUN apt-get update && apt-get install -y git unzip
WORKDIR /app
