FROM dunglas/frankenphp:1.12-php8.5-trixie

RUN install-php-extensions bcmath gd intl zip opcache pdo_pgsql fileinfo pcntl

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

COPY . .

RUN composer install --optimize-autoloader
