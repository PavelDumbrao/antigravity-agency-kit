---
name: google-ai-plan-maximizer
description: >-
  Compares Google AI plans (Free, Plus, Pro $19.99, Ultra 5x $99.99, Ultra 20x,
  Team/Workspace) and helps users get maximum value from included perks: Cloud
  credits, Colab CU, Flow/Omni Flash, Lyria, Genie, NotebookLM, and Third-Party
  Agents pilot.
---

# Максимизатор подписки Google AI

Используй этот скилл всегда, когда нужно:
- выбрать или оправдать тариф (`Pro $19.99` vs `Ultra 5x $99.99` vs `Ultra 20x` vs `Team`);
- сэкономить бюджет агентства за счёт **уже оплаченных бонусов** подписки Google AI;
- понять, почему кончается квота в Antigravity и как тратить её в 2–4 раза эффективнее.

Подробная таблица всех лимитов (декабрь 2026) лежит в [references/plan-comparison.md](references/plan-comparison.md) — читай её, прежде чем называть конкретные цифры.

## 1. Аудит «за что ты уже платишь, но не используешь»
Сверься с `agency/plan.md` и проверь каждый пункт:

1. **Google Developer Program credits (`$10 / $40 / $100` в мес. на `Pro / Ultra 5x / Ultra 20x`):**
   - Трать на **Gemini API**, **Vertex AI** (Batch API со скидкой 50%!), **Cloud Run** (serverless Docker с scale-to-zero для ботов, вебхуков и MCP-серверов).
   - Подсказывай пользователю проверять остаток в Google Builders Hub (`me.developers.google.com/benefits`) или AI Studio (`GDP credits`).
2. **Google Colab (`200 / 1 000 / 2 000 CU` в мес.):**
   - Используй для рендера видео, апскейла, обработки аудио, ML/Python-задач и тяжёлых скриптов, чтобы не греть ноутбук и не покупать отдельный GPU-сервер.
3. **Google Flow (`1 000 / 10 000 / 25 000` кредитов/мес. + `Omni Flash`):**
   - Генерация видео, картинок и (на Ultra) **4K-апскейл фото и видео** вместо отдельных платных видеосервисов.
4. **Google Flow Music (`10 000 / 30 000` кредитов/мес.):**
   - Оригинальные саундтреки и фоновая музыка для роликов и презентаций (`Lyria 3.5` на Pro, **`Lyria 4`** на Ultra).
5. **Project Genie (эксклюзив Ultra):**
   - Интерактивные 3D-миры и фоны для промо, Reels и концептов.
6. **NotebookLM (Gemini Notebook):**
   - Загрузка больших баз знаний клиентов, созвонов, PDF и ссылок — быстрое исследование с цитатами, саммари, аудио-подкасты и обучающие материалы.
7. **Пилот сторонних агентов (только Ultra, официальный вход без API-ключа):**
   - На тарифе Ultra можно подключать отдельные поддерживаемые внешние агенты (например, **OpenCode, Hermes Agent, OpenClaw**) через официальный вход Google (`ai.dev/connect`), экономя 5-часовые квоты Antigravity.
   - **Важное предупреждение по ToS:** запрещено вытаскивать OAuth-токены Antigravity в сторонние прокси/роутеры или делиться личным аккаунтом. Разрешён официальный headless `agy -p` и официальные интеграции из списка пилота.
8. **Бытовые и командные бонусы (экономия на подписках):**
   - `5 ТБ / 20 ТБ / 30 ТБ` Google One (семейный доступ до 5 чел.), `YouTube Premium Lite` (Pro) или `Family` (Ultra), `Google Home Standard/Advanced`, `Google Health Premium`, Gemini в Gmail/Docs/Meet/Vids, `Chrome Auto Browse`.

## 2. Как растянуть квоту Antigravity в 2–4 раза
1. По умолчанию включай **`Orchestrator`** (планировщик думает → быстрый `Gemini Helium`/`Hydrogen` делает правки и тесты).
2. Простые рутинные задачи и параллельный поиск отдавай быстрым моделям (`Gemini Helium` / `Hydrogen`), а не сжигай тяжёлые рассуждения на переименование файлов.
3. Используй `/compact` в длинных диалогах и `/btw` для коротких побочных вопросов.
4. Не запускай `/swarm` с 8 тяжёлыми воркерами на задачу, которую легко решит один агент.
5. Если нужно поработать сверх квоты — на личных планах Pro/Ultra можно включить `AI credit overages` (или `BYOK` Gemini API key для локальных чатов, но помни: при активном ключе BYOK локальные чаты идут строго по ключу и партнёрские модели временно недоступны).

## 3. Важный барьер: личный аккаунт vs Workspace/Team
- Потребительские планы (`Google AI Pro / Ultra`) работают **только на личных `@gmail.com`** аккаунтах в поддерживаемых регионах Google One (РФ в списке нет).
- На корпоративных планах (`Gemini Team Standard / Premium`, `Workspace PAYG`, `Gemini Enterprise`) нет 5-часовых потребительских окон и Google One кредитов — там корпоративная политика данных, админка и оплата сторонних моделей (Claude) через prepaid pay-as-you-go кредиты.

## 4. Правило свежести цифр
Тарифы, лимиты и условия пилота меняются. Перед покупкой или финальным сравнением обязательно сверь актуальные страницы:
- `https://antigravity.google/docs/plans`
- `https://antigravity.google/docs/models`
- `https://one.google.com/about/google-ai-plans/`
