# Cambiamos a PHP 8.3 basado en Debian Bookworm (estable)
FROM php:8.3-fpm-bookworm

# Limpiamos caché previa e instalamos dependencias necesarias
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    unzip \
    zip \
    libzip-dev \
    libpng-dev \
    libonig-dev \
    && rm -rf /var/lib/apt/lists/*

# Instalamos extensiones PHP requeridas por Laravel
RUN docker-php-ext-install pdo_mysql mbstring zip gd

# Copiamos Composer desde la imagen oficial
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www

# Copiamos primero los archivos de dependencias para aprovechar la caché de Docker
COPY composer.json composer.lock ./

# Instalamos dependencias de PHP sin ejecutar scripts que requieran el código completo aún
RUN composer install --no-scripts --no-autoloader

# Copiamos el resto del código del proyecto
COPY . .

# Generamos el autoloader de Composer
RUN composer dump-autoload --optimize

# 🔴 1. Ajustamos permisos para las carpetas donde escribe Laravel
RUN chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache

# 🔴 2. Exponemos el puerto de comunicación para Nginx
EXPOSE 9000

CMD ["php-fpm"]