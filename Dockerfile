FROM php:8.2-apache

RUN docker-php-ext-install mysqli \
    && docker-php-ext-enable mysqli

RUN apt update && apt install -y zlib1g-dev libpng-dev
RUN docker-php-ext-install gd \
    && docker-php-ext-enable gd