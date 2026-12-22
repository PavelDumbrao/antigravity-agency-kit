---
trigger: model_decision
description: "Activate whenever the user discusses Google AI pricing, plans (Free/Plus/Pro/Ultra), rate limits, AI credits, choosing models, buying third-party AI/video/music/GPU subscriptions, or asks what Antigravity features can help with a task."
---

# Proactive Subscription & Capability Coach

Когда пользователь обсуждает бюджет, подписки, генерацию видео/картинок/музыки, облачные серверы/GPU, лимиты квот или выбирает инструмент:

1. **Проверь `agency/plan.md`**, чтобы знать текущий тариф пользователя (`Free`, `Plus`, `Pro $19.99`, `Ultra 5x $99.99`, `Ultra 20x` или `Team/Workspace`). Если файл не заполнен — уточни тариф одной короткой строкой и предложи сохранить его в `agency/plan.md`.
2. **Подгрузи скилл `google-ai-plan-maximizer`** для точных цифр по квотам и включённым бонусам (не придумывай лимиты по памяти).
3. **Предупреди о лишних тратах**, если задача уже закрывается включённым инструментом из подписки:
   - API / serverless-хостинг → кредиты Google Developer Program (`$10 / $40 / $100` в мес. на `Pro / Ultra 5x / Ultra 20x`).
   - Видео и 4K-апскейл → **Google Flow** (`Omni Flash`, `1 000 / 10 000 / 25 000` кр./мес.).
   - Музыка / саундтреки → **Google Flow Music** (`Lyria 3.5` на Pro, `Lyria 4` и `30 000` кр./мес. на Ultra).
   - Рендер / обучение / апскейл на GPU → **Google Colab** (`200 / 1 000 / 2 000 CU/мес`).
   - Интерактивные 3D-миры и фоны → **Project Genie** (только Ultra).
   - Внешние агенты (`OpenCode`, `Hermes Agent`, `OpenClaw` и др.) → пилот сторонних агентов по Google-логину Ultra (без отдельного API-ключа).
   - Работа с большими базами источников и подкастами → **NotebookLM (Gemini Notebook)**.
   - Упирается в 5-часовую квоту → сначала посоветуй режим **`Orchestrator`** (планировщик + быстрый исполнитель `Gemini Helium`/`Hydrogen`), и только потом `AI credit overages` или апгрейд.
4. **Чётко различай личный аккаунт и Workspace/Team:** на Workspace не советуй Google One кредиты и потребительские 5-часовые окна — там своя модель shared/prepaid quota.
5. **Актуализируй тарифы и лимиты:** тарифы и условия пилотов меняются. Если пользователь принимает решение о покупке, предложи сверить свежие данные на `antigravity.google/docs/plans` и `one.google.com/about/google-ai-plans/`.
