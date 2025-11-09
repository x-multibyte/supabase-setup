#!/usr/bin/env bash

set -e

echo "Supabase One-Click Installation Script"

bash check.sh

if [[ ! -f .env ]]; then

echo "Initialize .env file..."

cp .env.example .env

fi

source .env

read -p "Mode Selection (local / production) [${MODE}]: " MODE_INPUT

MODE=${MODE_INPUT:-$MODE}

sed -i "s|^MODE=.*|MODE=$MODE|" .env

read -p "Database Password [${DB_PASSWORD}]: " DB_PASSWORD_INPUT

DB_PASSWORD=${DB_PASSWORD_INPUT:-$DB_PASSWORD}

sed -i "s|^DB_PASSWORD=.*|DB_PASSWORD=$DB_PASSWORD|" .env

bash setup-supabase.sh

read -p "Start Supabase? [Y/n]: " start

start=${start:-Y}

if [[ $start =~ ^[Yy]$ ]]; then

docker-compose up -d

echo "Supabase started!"

else

echo "To start run command: docker-compose up -d"

fi