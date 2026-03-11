#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ ! -f .env ]]; then
  cp .env.example .env
  echo "[setup] Создан .env из .env.example"
fi

# shellcheck disable=SC1091
source .env

if [[ "${VELOCITY_FORWARDING_SECRET:-change_me_super_secret}" == "change_me_super_secret" ]]; then
  echo "[setup] Генерирую VELOCITY_FORWARDING_SECRET..."
  SECRET=$(openssl rand -hex 16)
  if grep -q '^VELOCITY_FORWARDING_SECRET=' .env; then
    sed -i "s/^VELOCITY_FORWARDING_SECRET=.*/VELOCITY_FORWARDING_SECRET=$SECRET/" .env
  else
    echo "VELOCITY_FORWARDING_SECRET=$SECRET" >> .env
  fi
  VELOCITY_FORWARDING_SECRET="$SECRET"
fi

mkdir -p data/velocity data/lobby data/survival data/events data/anarchy1
cp velocity/velocity.toml.template data/velocity/velocity.toml
printf '%s' "$VELOCITY_FORWARDING_SECRET" > data/velocity/forwarding.secret

echo "[setup] Готово. Следующий шаг: docker compose up -d"
