# Supabase One-Click Deployment Script

This is a Bash toolkit for quickly deploying Supabase, supporting both local development and production environments (Traefik + HTTPS).

## Usage

```bash
curl -fsSL https://raw.githubusercontent.com/x-multibyte/supabase-setup/main/install-supabase.sh | bash

```

Or execute locally:

```bash
git clone https://github.com/x-multibyte/supabase-setup supabase && cd supabase

bash setup.sh

```

## File Description

- `.env.example` - Default environment variable template

- `check.sh` - Environment check script

- `setup-supabase.sh` - Generates docker-compose.yml

- `setup.sh` - Main configuration bootstrapping script

- `install-supabase.sh` - One-click remote installation script