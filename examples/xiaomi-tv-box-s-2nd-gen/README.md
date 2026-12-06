# Xiaomi TV Box S (2nd Gen) — зал

Базовый (пока не проверенный на реальном устройстве) список для чистой приставки из коробки.

## Важно

Это **не проверенный** список. Перед применением обязательно:

```bash
TV_HOST=<tv ip> tools/venv/bin/python -I tools/tv.py --probe
TV_HOST=<tv ip> tools/venv/bin/python -I tools/tv.py 'pm list packages'
```

Запишите точную модель, версию Android и сборку прошивки в заголовок `debloat.txt` — так список станет полезным следующим владельцам.

## Применение

```bash
TV_HOST=<tv ip> tools/disable.sh examples/xiaomi-tv-box-s-2nd-gen/debloat.txt
```

Откат:

```bash
TV_HOST=<tv ip> tools/restore.sh examples/xiaomi-tv-box-s-2nd-gen/debloat.txt
```

Строки с голосовым ассистентом, Chromecast и телефонным пультом **закомментированы** — раскомментируйте только то, чем точно не пользуетесь.

## Особенности

- Потоковая приставка: HDMI-in и тюнера нет, поэтому `live_tv_package` в `config.xml` оставляем пустым.
- Стоковый лаунчер `com.google.android.tvlauncher` отключается скриптом `launcher/build-and-install.sh` только после того, как новый лаунчер стал главным экраном.
- По окончании работ выключите отладку ADB на приставке и проверьте, что порт закрыт: `tools/adb-closed.py <tv ip>`.

В этом файле намеренно нет IP-адресов и имён сетей — правило репозитория.
