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

echo -e "${CYAN}${SET_BOLD}Check environment dependencies...${SET_END}"

check_command() {
  if ! command -v "$1" &>/dev/null; then
    echo -e "${SET_BOLD}${RED}Not detected $1 ${SET_END}"
    return 1
  else
    echo -e "${SET_BOLD}${GREEN} Installed $1 ${SET_END}"
  fi
}

missing=0
for cmd in docker "docker compose" jq openssl; do
  check_command ${cmd%% *} || missing=$((missing+1))
done

if [[ $missing -gt 0 ]]; then
  echo ""
  echo "There are missing dependencies; please install first."
    if ["$(uname)"=="Darwin"];then
    echo -e "brew install docker docker-compose"
    elif [ "$(expr substr $(uname -s) 1 5)"=="Linux" ]; then
    echo -e "apt install docker.io docker-compose jq openssl -y"
    elif ["$(expr substr $(uname -s) 1 10)"=="MINGW32_NT"];then    
    echo -e "Windows is not supported."
    fi
  exit 1
else
  echo ""
fi
