# AI Agency Kit для Google Antigravity

Готовая стартовая сборка («с одной кнопки»), которая превращает **Google Antigravity** в личное **AI-агентство и наставника**.

После установки Antigravity:
- **Знает все свои возможности** — 6 поверхностей (`App`, `Mobile`, `Web`, `CLI`, `IDE`, `SDK`), модели (`Gemini 4 Neon / Carbon / Helium / Hydrogen`, `Orchestrator`, `Claude 5.5`), slash-команды (`/plan`, `/grill-me`, `/swarm`, `/boost`, `/teamwork`, `/run-workflow`, `/browser`, `/generative_ui`, `/schedule`, `/automation`, `/learn`, `/compact`), `Remote Control`, `Remote Agents` и `SSH`.
- **Помнит твою подписку Google AI** (`Free / Plus / Pro $19.99 / Ultra 5x $99.99 / Ultra 20x / Team`) и **подсказывает, где сэкономить**: Cloud-кредиты (`$10/$40/$100`), Colab GPU (`200/1000/2000 CU`), Google Flow + Omni Flash + 4K, Flow Music (`Lyria 3.5 / Lyria 4`), Project Genie, NotebookLM, пилот сторонних агентов на Ultra.
- **Ведёт человека за руку** — от интервью и упаковки услуг до КП, сборки проектов, независимого QA и автоматизаций 24/7.
- **Подключает готовую команду из 5 агентов и 8 скиллов** — без единого секрета или приватного ключа внутри репозитория.

---

## Установка в 1 шаг (выбери удобный вариант)

### Вариант 1 — Одним промптом прямо внутри Antigravity (самый простой)
Открой Google Antigravity и отправь:

```text
Склонируй https://github.com/PavelDumbrao/antigravity-agency-kit, запусти безопасную установку (плагин + рабочую папку ~/my-ai-agency через install.sh или install.ps1), а затем сразу проведи мне /agency-start, чтобы настроить AI-агентство под мою нишу и подписку Google AI.
```

### Вариант 2 — Официальный плагин в 1 команду (CLI `agy`)
```bash
agy plugin install https://github.com/PavelDumbrao/antigravity-agency-kit
```
После установки открой любой проект в Antigravity и напиши **`/agency-start`**.

### Вариант 3 — Локально с шаблоном папки агентства (`agency/`)
**macOS / Linux:**
```bash
git clone https://github.com/PavelDumbrao/antigravity-agency-kit.git
cd antigravity-agency-kit
bash install.sh --all --workspace "$HOME/my-ai-agency"
```
*(Для предпросмотра без изменений добавь `--dry-run`; существующие файлы в `agency/` не перезаписываются без `--force`, а перед заменой делается `.bak-*` копия.)*

**Windows (PowerShell):**
```powershell
git clone https://github.com/PavelDumbrao/antigravity-agency-kit.git
cd antigravity-agency-kit
powershell -ExecutionPolicy Bypass -File .\install.ps1 -All -Workspace "$HOME\my-ai-agency"
```

---

## Что внутри

### 5 готовых агентов агентства (`agents/`)
| Агент | Роль | Доступ |
|---|---|---|
| **`agency-director`** | Главный оркестратор: держит план, ведёт человека, распределяет задачи и принимает результат | Главный агент (`sandbox`) |
| **`client-strategist`** | Аналитик, упаковка услуг, прайсинг, брифы и коммерческие предложения | Read-only + поиск |
| **`builder-lead`** | Сборка сайтов, ботов, скриптов, интеграций и автоматизаций | `sandbox` |
| **`qa-verifier`** | Независимый приёмщик: баги, соответствие ТЗ, утечки секретов, UX | Read-only + поиск |
| **`content-producer`** | Сценарии, контент-планы и промпты под Nano Banana / Flow / Lyria / Genie / NotebookLM | Read-only + поиск |

> Выбрать агента напрямую: в селекторе агентов в **Antigravity App**, через `/agents` в CLI или `agy --agent agency-director`.

### 8 скиллов (`skills/`, автоматически доступны как `/<имя>`)
| Скилл | Зачем нужен |
|---|---|
| **`/agency-start`** | Интерактивный мастер запуска: за 3 минуты заполняет профиль, тариф, услуги, воронку и план на 30 дней |
| **`antigravity-mastery`** | Полная карта 6 поверхностей, моделей, всех slash-команд, `Sandbox`, `Hooks`, `MCP` и плагинов |
| **`google-ai-plan-maximizer`** | Сравнение `Free / Plus / Pro / Ultra 5x / Ultra 20x / Team` + аудит неиспользованных бонусов подписки |
| **`agent-orchestration-playbook`** | Матрица выбора `Orchestrator` / `Subagents` / `/swarm` / `/boost` / `/teamwork` / `/run-workflow` + готовые промпты |
| **`agency-delivery-workflow`** | 6-этапный конвейер клиентского проекта: бриф → план → сборка → QA → сдача → `/learn` |
| **`agency-client-proposal`** | Структура сильного КП, вилки цен, границы скоупа и интерактивные калькуляторы `/generative_ui` |
| **`agency-automations-and-remote`** | `/schedule`, облачные `Automations`, `Remote Agents`, `Remote Control`, `Mobile` и `SSH` |
| **`agency-memory-and-hygiene`** | Как устроить память агентства (`AGENTS.md`, `rules`, `skills`, `agency/`), `/learn`, `/compact` и гигиену секретов |

### Умные правила (`rules/`)
- **`rules/AGENTS.md`** (`always_on`) — превращает Antigravity в проактивного сооснователя: помнит путь человека, проверяет `agency/profile.md` и `agency/plan.md`, и когда это реально полезно, добавляет короткую подсказку **`💡 Можно проще / выгоднее:`**.
- **`rules/subscription-coach.md`** (`model_decision`) — активируется при обсуждении бюджетов, подписок, видео/музыки/GPU и квот, чтобы не давать пользователю зря платить за то, что уже входит в Google AI.

### Шаблон рабочего пространства (`templates/agency/`)
- `agency/profile.md` — ниша, ЦА, УТП, цель на 30 дней
- `agency/plan.md` — твой тариф Google AI и чек-лист подключённых бонусов
- `agency/services.md` — продуктовая линейка из 3 пакетов
- `agency/pipeline.md` — простая markdown-воронка лидов и проектов
- `agency/playbooks/client-intake.md` — готовая анкета брифа клиента
- `agency/roadmap-30-days.md` — пошаговый план на первый месяц

---

## Быстрые команды после установки
1. **`/agency-start`** — настроить агентство под себя.
2. **`/grill-me Помоги мне выбрать первую нишу и упаковать 3 пакета услуг`** — если ещё не определился с нишей.
3. **`Разбери мой тариф Google AI по agency/plan.md и скажи, какие включённые возможности я упускаю`** — аудит экономии.
4. **`/generative_ui Сделай интерактивный ROI-калькулятор для моего клиента`** — демо для продажи услуг.
5. **`/plan /grill-me Собери мой первый демо-кейс и проверь его через /browser`** — первый проект в портфолио.

---

## Безопасность
- Репозиторий не содержит никаких API-ключей, токенов, паролей или приватных данных.
- Скрипты установки (`install.sh` / `install.ps1`) поддерживают `--dry-run`, не перезаписывают существующие файлы `agency/*.md` без `--force`, делают `.bak-*` бэкап и добавляют `agency/private/`, `agency/secrets/` и `.env` в `.gitignore`.
- Если ты используешь **Remote Agents (Cloud)** для работы с реальными клиентами — храни папку агентства в **приватном** GitHub-репозитории.

---

## Актуальность данных о тарифах
Таблица тарифов и лимитов в `skills/google-ai-plan-maximizer/references/plan-comparison.md` сверена с официальной документацией на **декабрь 2026**. Перед покупкой проверяй свежие условия на:
- [antigravity.google/docs/plans](https://antigravity.google/docs/plans)
- [antigravity.google/docs/models](https://antigravity.google/docs/models)
- [one.google.com/about/google-ai-plans/](https://one.google.com/about/google-ai-plans/)

---

## Связанные открытые наборы
- **[antigravity-skills](https://github.com/PavelDumbrao/antigravity-skills)** — коллекция практических медиа-, видео- и Colab-скиллов для Antigravity.
- **[antigravity-video-kit](https://github.com/PavelDumbrao/antigravity-video-kit)** — пошаговая настройка видео-сервисов Google Flow / Vids.
- **[elevenlabs-agent-kit](https://github.com/PavelDumbrao/elevenlabs-agent-kit)** — качественная озвучка и голос через ElevenLabs MCP.

---

## Лицензия
[MIT](LICENSE)
