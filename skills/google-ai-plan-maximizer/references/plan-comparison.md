# Сравнение тарифов Google AI для Antigravity (декабрь 2026)

Источник: официальные страницы `antigravity.google/pricing`, `antigravity.google/docs/plans`, `antigravity.google/docs/models`, `one.google.com/about/google-ai-plans/` (сверено 21.12.2026). Цены указаны для US-региона в USD и могут отличаться по странам.

## Личные планы (Google One, `@gmail.com`)

| Параметр | Free (`$0`) | Plus | Pro (`$19.99/мес`) | Ultra 5x (`$99.99/мес`) | Ultra 20x (старший) |
|---|---|---|---|---|---|
| **Квота Antigravity** | Недельная базовая | Недельная базовая | Высокая (5-ч окно + неделя) | **5× от Pro** (5-ч окно + неделя) | **20× от Pro** (максимальная) |
| **Модели Gemini** | Helium, Hydrogen | Helium, Hydrogen | Neon, Carbon, Helium, Hydrogen, Orchestrator* | Все модели | Все модели |
| **Claude 5.5 (Opus / Sonnet)** | ❌ | ❌ | ✅ *(не на trial)* | ✅ | ✅ |
| **`/boost`, `/teamwork`, облачные Automations** | ❌ | ❌ | ✅ | ✅ | ✅ |
| **`/swarm`, `/browser`, `/run-workflow`, Remote Control/Agents, Mobile** | ✅ | ✅ | ✅ | ✅ | ✅ |
| **AI credit overages** | ❌ | ❌ | ✅ | ✅ | ✅ |
| **Пилот сторонних агентов (без API-ключа)** | ❌ | ❌ | ❌ | ✅ | ✅ (высший пул) |
| **Google Developer Program credits (Cloud / API)** | — | — | `$10/мес` | **`$40/мес`** | **`$100/мес`** |
| **Google Colab (GPU/TPU)** | — | `50 CU/мес` | `200 CU/мес` | **`1 000 CU/мес`** | **`2 000 CU/мес`** |
| **Google Flow (Omni Flash, видео/фото)** | — | `200 кр./мес` | `1 000 кр./мес` | **`10 000 кр./мес` + 4K** | **`25 000 кр./мес` + 4K** |
| **Google Flow Music** | — | `3 000 кр./мес` (Lyria 3.5) | `10 000 кр./мес` (Lyria 3.5) | **`30 000 кр./мес` (Lyria 4)** | **`30 000 кр./мес` (Lyria 4)** |
| **Project Genie (3D-миры)** | — | ❌ | ❌ | ✅ | ✅ |
| **Хранилище Google One (до 5 чел.)** | 15 ГБ | 400 ГБ / 2 ТБ | 5 ТБ | **20 ТБ** | **30 ТБ** |
| **YouTube Premium** *(зависит от страны)* | — | — | Lite (1 чел.) | **Family (до 6 чел.)** | **Family (до 6 чел.)** |
| **Google Home / Health Premium** | — | — | Standard + Health | **Advanced + Health** | **Advanced + Health** |

\* На стандартных бесплатных/промо trial-версиях Google AI Pro квота ниже и часть моделей (`Neon`, `Carbon`, `Claude 5.5`, кастомный `Orchestrator`) может быть ограничена до перехода на платный тариф.

## Бизнес и корпоративные планы (рабочие аккаунты)

| План | Цена (ориентир) | Главное отличие |
|---|---|---|
| **Gemini Team Standard** | от `$20`/место/мес (при оплате за год) | До 200 мест, квота ~1× Pro (не пулится), данные не используются для обучения, Claude — через prepaid PAYG |
| **Gemini Team Premium** | от `$100`/место/мес (при оплате за год) | До 200 мест, **5× от Team Standard**, админка, Claude — через prepaid PAYG; нет потребительских бонусов Google One |
| **Workspace Pay-as-you-go** | `$0`/место + prepaid кредиты | Оплата по токенам с автопополнением, без лимита мест |
| **Gemini Enterprise** | от `$30`/место/мес (или PAYG) | Пулируемая квота, условия Google Cloud Terms, комплаенс |
| **BYOK (Gemini API key)** | По прайсу API | Для локальных чатов, CI/CD (`agy -p`) и Python SDK |

## Когда имеет смысл апгрейдиться
- **Остаться на Free:** знакомство с интерфейсом, лёгкие скрипты, учёба.
- **Взять Pro (`$19.99/мес`):** лучший старт для агентства — открывает почти **весь** функционал Antigravity (`Neon`, `Carbon`, `Claude 5.5`, `Orchestrator`, `/boost`, `/teamwork`, облачные `Automations`).
- **Перейти на Ultra 5x (`$99.99/мес`):** если ты работаешь в Antigravity ежедневно и упираешься в лимиты Pro, нужен пилот сторонних агентов или окупаешь бандл за счёт `$40` Cloud-кредитов, `1 000 CU` Colab, `10 000` кредитов Flow с 4K, Lyria 4, 20 ТБ и YouTube Family.
- **Перейти на Ultra 20x:** интенсивное ежедневное агентское производство с тяжёлыми `/swarm`, `/teamwork`, 25K кредитов Flow, 2 000 CU Colab и `$100/мес` Cloud-кредитов.
