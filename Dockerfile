FROM php:8.4-cli

# Install dependencies
RUN apt-get update && apt-get install -y \
    libsqlite3-dev \
    zip unzip git curl \
    && docker-php-ext-install pdo pdo_sqlite bcmath \
    && apt-get clean

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /app

# Copy files
COPY . .

# Install dependencies
RUN composer install --no-dev --optimize-autoloader

# Permissions
RUN chmod -R 775 storage bootstrap/cache

# Create database directory if not exists
RUN mkdir -p database

# Port dari Render
ENV PORT=8080

# Start server
CMD php artisan migrate --force && php artisan serve --host=0.0.0.0 --port=$PORT