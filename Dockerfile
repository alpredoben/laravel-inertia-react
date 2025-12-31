# Stage 1: Build Node Assets
FROM node:20-alpine AS node-builder

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .
RUN npm run build

# Stage 2: PHP Dependencies
FROM composer:latest AS composer-builder

WORKDIR /app

COPY composer*.json ./
RUN composer install --no-dev --optimize-autoloader --no-interaction --prefer-dist

# Stage 3: Production Image
FROM php:8.3-fpm-alpine

# Install minimal dependencies
RUN apk add --no-cache \
    postgresql-dev \
    nginx \
    supervisor \
    libpng-dev \
    oniguruma-dev \
    && docker-php-ext-install pdo pdo_pgsql pgsql mbstring exif pcntl bcmath gd opcache

# Redis extension
RUN apk add --no-cache $PHPIZE_DEPS \
    && pecl install redis \
    && docker-php-ext-enable redis \
    && apk del $PHPIZE_DEPS

# Create log directories
RUN mkdir -p /var/log/supervisor \
    && mkdir -p /var/log/nginx \
    && mkdir -p /var/log/php \
    && touch /var/log/php_errors.log \
    && chmod -R 755 /var/log

WORKDIR /var/www

# Copy built assets from node-builder
COPY --from=node-builder /app/public/build /var/www/public/build

# Copy composer dependencies
COPY --from=composer-builder /app/vendor /var/www/vendor

# Copy application files
COPY . .

# PHP Production Configuration
RUN echo "display_errors = Off" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "log_errors = On" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "error_log = /var/log/php_errors.log" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "memory_limit = 256M" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "opcache.enable=1" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "opcache.memory_consumption=256" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "opcache.interned_strings_buffer=16" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "opcache.max_accelerated_files=10000" >> /usr/local/etc/php/conf.d/production.ini \
    && echo "opcache.validate_timestamps=0" >> /usr/local/etc/php/conf.d/production.ini

# Create required directories
RUN mkdir -p storage/framework/cache \
    && mkdir -p storage/framework/sessions \
    && mkdir -p storage/framework/views \
    && mkdir -p storage/logs \
    && mkdir -p bootstrap/cache

# Set permissions (immutable approach)
RUN chown -R www-data:www-data /var/www \
    && chmod -R 755 /var/www/storage \
    && chmod -R 755 /var/www/bootstrap/cache

# Nginx configuration
COPY docker/nginx/production.conf /etc/nginx/http.d/default.conf

# Supervisor configuration
COPY docker/supervisor/production.conf /etc/supervisor/conf.d/supervisord.conf

EXPOSE 80

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
