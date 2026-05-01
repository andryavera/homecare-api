#!/bin/bash

set -e

echo "Fixing Laravel permissions..."

# Ensure directories exist
mkdir -p storage bootstrap/cache
mkdir -p storage/framework/{cache,sessions,views}

# Fix ownership
chown -R www-data:www-data storage bootstrap/cache

# Fix permissions
chmod -R 775 storage bootstrap/cache

echo "Permissions fixed."

# Run Apache (default CMD)
exec apache2-foreground