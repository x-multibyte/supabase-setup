#!/usr/bin/env bash
set -e

BG_BLACK="\033[40m"
BG_RED="\033[41m"
BG_GREEN="\033[42m"
BG_YELLOW="\033[43m"
BG_BLUE="\033[44m"
BG_PURPLE="\033[45m"
BG_CYAN="\033[46m"
BG_WHITE="\033[47m"

BLACK="\033[30m"
RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[34m"
PURPLE="\033[35m"
CYAN="\033[36m"
WHITE="\033[37m"

SET_END="\033[0m"
SET_CLEAR="\033[0m"
SET_BOLD="\033[1m"
SET_UNDERLINE="\033[4m"
SET_FLASH="\033[5m"


REPO_URL="https://github.com/x-multibyte/supabase-setup.git"
INSTALL_DIR="$PWD/supabase"

if ! command -v git &>/dev/null; then
  echo -e "${RED}git is not installed, please install it first.${SET_END}"
  exit 1
fi
if [[ -d "$INSTALL_DIR" ]]; then
  echo -e "${YELLOW}The directory already exists, perform the update...${SET_END}"
  cd "$INSTALL_DIR"
  git pull --quiet
else
  echo -e "${SET_FLASH}${YELLOW}Downloading the Supabase deployment script...${SET_END}"
  git clone --depth=1 "$REPO_URL" "$INSTALL_DIR" >/dev/null
  cd "$INSTALL_DIR"
fi

bash check.sh

if [[ ! -f .env ]]; then
  cp .env.example .env
fi

source .env

read -p "Select the mode of operation (local / production) [${MODE:-local}]: " mode
MODE=${mode:-${MODE:-local}}
read -p "Database password [${DB_PASSWORD:-supabase}]: " pw
DB_PASSWORD=${pw:-${DB_PASSWORD:-supabase}}

sed -i "s|^MODE=.*|MODE=$MODE|" .env
sed -i "s|^DB_PASSWORD=.*|DB_PASSWORD=$DB_PASSWORD|" .env

bash setup-supabase.sh

read -p "Start Supabase now? [Y/n]: " confirm
confirm=${confirm:-Y}
if [[ $confirm =~ ^[Yy]$ ]]; then
  docker compose up -d
  echo -e "${GREEN}${SET_BOLD}Supabase is up and running!${SET_END}"
else
  echo -e "${GREEN}${SET_BOLD}To start supabase run: `cd $INSTALL_DIR && docker compose up -d`${SET_END}"
fi
