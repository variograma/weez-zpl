#!/bin/sh
set -e

composer install --no-interaction --prefer-dist

vendor/bin/phpstan analyse --configuration=phpstan.neon.dist

vendor/bin/phpunit --configuration=phpunit.xml.dist
