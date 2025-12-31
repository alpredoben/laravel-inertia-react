#!/bin/sh
set -e

echo "Starting Laravel Application..."

# Wait for PostgreSQL
echo "Waiting for PostgreSQL..."
until nc -z db 5432; do
  sleep 1
done
echo "PostgreSQL is ready"

# Prepare .env
if [ ! -f ".env" ]; then
  echo "Creating .env file"
  cp .env.example .env
fi

# Fix permissions early
chown -R www-data:www-data storage bootstrap/cache
chmod -R 775 storage bootstrap/cache

# Generate APP_KEY if empty
if ! php artisan key:generate --show >/dev/null 2>&1; then
  echo "Generating APP_KEY"
  php artisan key:generate --force
fi

# Run migrations (non-fatal)
echo "Running migrations"
php artisan migrate --force || true

# Clear caches
php artisan optimize:clear

# Cache for production
php artisan optimize

# Create storage link safely
if [ ! -L "public/storage" ]; then
  php artisan storage:link
fi

echo "Laravel Application is ready"

# Start PHP-FPM properly
exec php-fpm
