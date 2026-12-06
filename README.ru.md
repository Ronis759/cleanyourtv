<p align="center">
  <a href="https://cleanyour.tv"><img src="docs/banner.png" alt="CleanYourTV. Ваш телевизор без рекламы. Уберите лишнее с любого Android TV или Google TV через Wi-Fi и замените главный экран, полный рекламы, на чистый лаунчер в стиле Apple TV. Без root, без кабеля, ничего не удаляется, а откат — одна строка." width="800"></a>
</p>

<p align="center">
  Читать на других языках: <a href="README.md">English</a> · <a href="README.he.md" lang="he" dir="rtl">עברית</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">正體中文</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.ja.md">日本語</a> · <a href="README.it.md">Italiano</a> · <a href="README.pt-BR.md">Português</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.de.md">Deutsch</a> · <a href="README.uk.md">Українська</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.uz.md">Oʻzbekcha</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.el.md">Ελληνικά</a> · <a href="README.th.md">ภาษาไทย</a>
</p>

<p align="center">
  <a href="https://github.com/Gathin23/cleanyourtv/stargazers"><img src="https://img.shields.io/github/stars/Gathin23/cleanyourtv?style=flat&cacheSeconds=1800&color=cfffcf&labelColor=15181e" alt="Звёзды"></a>
  <a href="https://github.com/Gathin23/cleanyourtv/pulls?q=is%3Amerged"><img src="https://img.shields.io/github/issues-search?query=repo%3AGathin23%2Fcleanyourtv%20is%3Apr%20is%3Amerged&style=flat&cacheSeconds=1800&label=merged%20PRs&color=cfffcf&labelColor=15181e" alt="Слитые PR"></a>
  <a href="https://github.com/Gathin23/cleanyourtv/network/members"><img src="https://img.shields.io/github/forks/Gathin23/cleanyourtv?style=flat&cacheSeconds=1800&color=cfffcf&labelColor=15181e" alt="Форки"></a>
  <a href="https://github.com/Gathin23/cleanyourtv/graphs/contributors"><img src="https://img.shields.io/github/contributors/Gathin23/cleanyourtv?style=flat&cacheSeconds=1800&color=cfffcf&labelColor=15181e" alt="Участники"></a>
  <a href="https://buymeacoffee.com/gathint"><img src="https://img.shields.io/badge/support-%E2%9D%A4-ff5e8a?style=flat&labelColor=15181e" alt="Поддержать, угостить кофе"></a>
  <a href="https://www.producthunt.com/products/cleanyourtv"><img src="https://img.shields.io/badge/Product%20Hunt-upvote%20%E2%96%B2-da552f?style=flat&logo=producthunt&logoColor=white&labelColor=15181e" alt="CleanYourTV на Product Hunt"></a>
</p>

> Это сокращённый перевод. Полная версия на английском: [README.md](README.md).

## С чего начать

| У вас есть | Перейдите сюда |
|---|---|
| **Android TV или Google TV** | [Быстрый старт](#быстрый-старт): ассистент по программированию сделает всё примерно за пятнадцать минут. |
| **Samsung (Tizen), LG (webOS), Roku, Vizio или Hisense VIDAA** | [cleanyour.tv/not-android](https://cleanyour.tv/not-android): CleanYourTV там не работает, но слежку можно выключить пультом. |
| **Телефон или ноутбук, без ассистента** | Одно из [приложений сообщества](https://cleanyour.tv/app) для Android, Mac и Windows от независимых разработчиков. |
| **Хотите сначала посмотреть** | [Что вы получите](#что-вы-получите): скриншоты нового главного экрана. |

**Официальные ссылки:** [cleanyour.tv](https://cleanyour.tv) и этот репозиторий. Другие домены с таким же названием, например cleanyourtv.com, к проекту не относятся ([#1004](https://github.com/Gathin23/cleanyourtv/issues/1004)). CleanYourTV не публикует приложения в магазинах приложений; clean-your-tv.net также не принадлежит проекту.

[Как это работает](#как-это-работает) · [Быстрый старт](#быстрый-старт) · [Что вы получите](#что-вы-получите) · [Поддерживаемые устройства](#поддерживаемые-устройства) · [Восстановление](#восстановление-телевизора) · [После обновления прошивки](#после-обновления-прошивки) · [Дополнительно](#дополнительно)

## Как это работает

У Android TV такой же отладочный мост, как у Android-телефонов. Включаете отладку USB в опциях разработчика, один раз разрешаете своему компьютеру — дальше всё стандартными средствами Android:

| Шаг | Что происходит |
|---|---|
| **Резервная копия** | Список установленных пакетов и настроек. |
| **Отключение** | Телеметрия производителя, рекламные сервисы, контентные строки и предустановленный мусор — командой `pm disable-user`. Ничего не удаляется, поэтому скрипт восстановления может отменить каждый шаг. |
| **Установка** | Небольшой нативный лаунчер, который становится главным экраном. |

**Без root, без кабеля, ничего не удаляется, и откат в одну строку, если передумаете.**

«Мусор» у каждого бренда свой, поэтому инструкция [`PROMPT.md`](PROMPT.md) просит ассистента сначала найти его на вашем устройстве и спрашивает разрешения, прежде чем тронуть что-то, чем вы пользуетесь.

## Быстрый старт

| У вас есть | Что делать |
|---|---|
| **Компьютер** | Используйте [`PROMPT.md`](PROMPT.md) с ассистентом по программированию: три шага ниже. |
| **Компьютер без ассистента** | Выполните три шага сами: команды есть в [полном README](README.md#doing-it-by-hand). |
| **Телефон или ноутбук, без ассистента** | Выберите одно из [приложений сообщества](https://cleanyour.tv/app). |

Три шага рассчитаны на ассистента: компьютер должен быть в той же сети Wi-Fi, что и телевизор, с доступом к терминалу, а также с Python 3, JDK версии 17–22 и Android SDK platform 34 со build-tools 34 (там ассистент собирает лаунчер).

Подойдут Claude Code, Codex, Gemini CLI, Antigravity CLI или DeepSeek Harness.

| Где | Что делать |
|---|---|
| **1. На телевизоре** | Настройки → Настройки устройства → О устройстве → нажмите OK на «Сборка» семь раз → назад → Опции разработчика → включите **Отладку по USB**. Если видите переключатель сетевой отладки / ADB, включите и его. Не выключайте телевизор. |
| **2. На компьютере** | Склонируйте репозиторий и откройте эту папку в ассистенте (`git clone https://github.com/Gathin23/cleanyourtv`), затем вставьте [`PROMPT.md`](PROMPT.md) и укажите модель своего телевизора. |
| **3. Следуйте шагам** | Примите запрос «Разрешить отладку по USB?» на телевизоре, затем ответьте на вопросы: какими приложениями пользуетесь, размер дока и порядок иконок, оставлять ли голосового ассистента, Chromecast и обновления. |

Клонирование важно: ассистент использует готовые `tools/disable.sh` и `launcher/build-and-install.sh` из этого репозитория, а не пишет свои. Именно там хранятся резервная копия, защита главного экрана и запись для отката.

Ассистент делает резервную копию, убирает лишнее, собирает и ставит лаунчер и проверяет каждый шаг скриншотами с телевизора. С этим репозиторием как контекстом занимает около пятнадцати минут.

## Что вы получите

Главный экран в стиле Apple TV, который не мешает:

| Часть | Как выглядит |
|---|---|
| **Чёрный главный экран** | Док из четырёх любимых приложений в скруглённой плашке, как в Apple TV. |
| **Верхняя полка** | Крупно показывает приложение в фокусе, с мягким свечением цвета его иконки. |
| **Сетка остальных приложений** | Выезжает вверх при нажатии «Вниз». |
| **Одна «стеклянная» подсветка** | Перескакивает с плитки на плитку; плитка в фокусе приподнимается и показывает название. |
| **Три матовые кнопки** | Входы (HDMI под вашими именами, AV, эфирное ТБ), Wi-Fi или Ethernet с именем сети, Настройки. |
| **Приветствие, тонкие часы и дата** | Шрифтом [Outfit](https://fonts.google.com/specimen/Outfit) и такая же экран-заставка с часами. Включите `show_stats` в конфиге или теме, чтобы под часами появилась строка: CPU, свободная память и место. По умолчанию выключено. |
| **Темы и карточки-модули** | Темы меняют цвета, обои, док и число колонок без пересборки; модули позволяют другим приложениям добавить свою плитку — только с вашего согласия. |

И телевизор, который перестал работать против вас: без спонсорских строк, без назойливого «Discover», без аналитики «на домой» и без приложений, которые вы не просили.

Подробнее с примерами скриншотов — в [полном README](README.md#what-you-get).

## Поддерживаемые устройства

Всё, что работает на **Android TV** или **Google TV** (включая приставки Xiaomi TV Box и Tanix).

| Платформа | Что работает |
|---|---|
| **Android TV / Google TV** | Уборка лишнего и лаунчер. |
| **Fire TV** | Только уборка (Fire OS не отдаёт главный экран стороннему лаунчеру). |
| **Samsung (Tizen), LG (webOS), Roku, Vizio, Hisense VIDAA** | Не поддерживаются — там нет ADB. Используйте [cleanyour.tv/not-android](https://cleanyour.tv/not-android). |

Проверенные списки для 537 моделей 147 брендов лежат в [examples/](examples/). Если вашей модели нет, инструкция найдёт лишнее сама, а вы потом сможете добавить свой список.

## Восстановление

Сохраните применённый список. Одна строка возвращает телевизор в исходное состояние:

```bash
TV_HOST=<ip-телевизора> tools/restore.sh examples/<ваш-телевизор>/debloat.txt
```

До любых изменений `tools/disable.sh` записывает состояние телевизора в `~/.cleanyourtv/`. Восстановление проигрывает эту запись: пакеты, которые вы отключили сами, останутся отключёнными, а главный экран вернётся к исходному компоненту. Сам лаунчер остаётся установленным — удалите его в Настройках → Приложения, если он больше не нужен. Подробнее: [docs/restore.md](docs/restore.md).

## После обновления прошивки

Обновление ставит систему поверх очищенной: отключённые пакеты возвращаются, главный экран снова становится штатным. Снова откройте ADB и сверьте телевизор со списком; флаг `--fix` вернёт отключения на место:

```bash
TV_HOST=<ip-телевизора> tools/venv/bin/python -I tools/check.py examples/<ваш-телевизор>/debloat.txt
```

Подробнее: [docs/firmware-updates.md](docs/firmware-updates.md).

## Дополнительно

- [Полный README (английский)](README.md) — все разделы, таблицы и скриншоты.
- [PROMPT.md](PROMPT.md) — инструкция для ассистента.
- [docs/launcher.md](docs/launcher.md) — настройки лаунчера, языки, клавиши пульта.
- [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) — что делать, если что-то пошло не так.
- [docs/faq.md](docs/faq.md) — частые вопросы.
- [CONTRIBUTING.md](CONTRIBUTING.md) — как добавить список своего телевизора.

Проект распространяется по лицензии MIT, см. [LICENSE](LICENSE). Шрифт Outfit — под SIL Open Font License, см. `launcher/FONT-LICENSE-OFL.txt`.
