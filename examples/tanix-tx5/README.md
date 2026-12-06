# Tanix TX5 — базовый список

Базовый (пока не проверенный на реальном устройстве) список для чистой приставки Tanix TX5 на Amlogic.

Используется двумя экземплярами в одном доме:

| Экземпляр | Где | Что применяется |
|---|---|---|
| Tanix TX5 №1 | кухня | этот `debloat.txt` + одинаковый лаунчер |
| Tanix TX5 №2 | спальня | этот `debloat.txt` + одинаковый лаунчер |

IP-адреса и имена сетей в репозиторий **не записываются** (правило `AGENTS.md`). Подставьте `<tv ip>` в командах.

## Важно

Список **не проверен**. Перед применением на каждой приставке:

```bash
TV_HOST=<tv ip> tools/venv/bin/python -I tools/tv.py --probe
TV_HOST=<tv ip> tools/venv/bin/python -I tools/tv.py 'pm list packages'
TV_HOST=<tv ip> tools/venv/bin/python -I tools/tv.py 'dumpsys activity activities | grep mFocusedApp'
```

Запишите точную сборку прошивки и найденные пакеты в заголовок `debloat.txt`, чтобы список стал полезным другим владельцам.

## Применение

```bash
TV_HOST=<tv ip> tools/disable.sh examples/tanix-tx5/debloat.txt
```

Откат:

```bash
TV_HOST=<tv ip> tools/restore.sh examples/tanix-tx5/debloat.txt
```

## Особенности Amlogic

- **Не отключайте** `com.droidlogic*` — это системные сервисы Amlogic (Bluetooth, HDMI-CEC).
- Стоковый лаунчер сначала определите через `dumpsys`; на некоторых сборках это `com.google.android.tvlauncher`.
- Потоковая приставка: `live_tv_package` в `config.xml` оставляем пустым.
- По окончании выключите отладку ADB и проверьте порт: `tools/adb-closed.py <tv ip>`.

Лаунчер ставим одинаковый на всех трёх приставках: `launcher/build-and-install.sh`.
