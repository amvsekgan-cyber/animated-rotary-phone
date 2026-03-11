# HolyWorld-style Minecraft stack (Velocity + Paper + Multiverse)

Сеть под вашу концепцию: **botfilter -> captcha -> register/login -> hub -> выбор анархии**.

## Текущий pipeline входа

1. Игрок подключается к `velocity`.
2. `LimboFilter` (Velocity) режет ботов и флудаки.
3. Игрок заходит в `lobby`.
4. В `lobby` плагин `AuthMe` делает капчу + `/reg`/`/l`.
5. После авторизации в хабе игрок выбирает `Анархию #1`:
   - через NPC (Citizens + CommandNPC),
   - или через предмет в 1-м слоте (ItemJoin + DeluxeMenus).

## Что уже добавлено

- Proxy: Velocity
- Backends: `lobby`, `survival`, `events`, `anarchy1`
- Мультиверсия: ViaVersion + ViaBackwards + ViaRewind
- Минимальная версия клиента: **1.16.5**
- Multiverse на backend-серверах

## Важная структура

- `docker-compose.yml` — вся сеть
- `velocity/velocity.toml.template` — прокси-конфиг
- `scripts/setup-network.sh` — bootstrap
- `templates/lobby/plugins/AuthMe/config.yml` — register/login/captcha
- `templates/lobby/plugins/DeluxeMenus/*` — меню выбора анархии
- `templates/lobby/plugins/ItemJoin/items.yml` — предмет в 1-м слоте
- `templates/anarchy1/*` — отдельный сервер анархии

## Быстрый старт

```bash
make preflight
make setup
make up
make logs
```

`make preflight` проверяет, что Docker установлен, compose-плагин доступен и демон запущен.

## Логика анархии (как просили)

На `anarchy1`:
- `LEVEL=anarchy_spawn` — отдельный мир спавна.
- Обычные миры остаются стандартными: `world`, `world_nether`, `world_the_end`.
- Подсказки по созданию миров находятся в `templates/anarchy1/plugins/Multiverse-Core/README.txt`.

## Что нужно поставить вручную (для NPC + GUI)

Из-за нестабильных direct-download ссылок некоторых плагинов рекомендуется вручную положить в `/data/lobby/plugins`:

- Citizens
- CommandNPC
- DeluxeMenus
- ItemJoin
- PlaceholderAPI (рекомендуется)

Базовые конфиги для ItemJoin/DeluxeMenus/Citizens уже в `templates/lobby/plugins`.

## Следующий шаг

Готов продолжить и сразу сделать:
- полноценный auth backend (отдельный сервер только под login/register),
- SQL-связку LuckPerms,
- оформление хаба (NPC layout + меню + команды + права).
