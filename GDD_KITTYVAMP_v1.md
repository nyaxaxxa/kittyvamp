# KittyVamp — Game Design Document (v1)

## 1) Vision
**Жанр:** top-down action RPG (mobile-first, iOS), с возможностью портирования на PC/console.  
**Референс:** Cat Quest (темп, доступность), + глубже мета, контроль качества, production-процесс.  
**Fantasy:** ты кот-вампир, хозяин острова, отбиваешь мир от фракций, открываешь зоны, побеждаешь боссов.

## 2) Core Pillars
1. **Понятно за 30 секунд** — стик + 2 кнопки (рывок, удар).
2. **Быстро и сочно** — короткие сессии 3–8 мин, высокая отзывчивость.
3. **Милый стиль + глубина** — charm-визуал, но серьёзный прогресс/билды.
4. **Mobile production-ready** — 60 FPS, low memory, clean UX.

## 3) Target Platforms
- **Primary:** iOS (Unity 2D URP, pseudo-3D look)
- **Secondary:** Android, Steam, Switch (после вертикального среза)

## 3.1) Product Decisions (approved)
1. Движок: **Unity** (миграция со SpriteKit прототипа)
2. Монетизация: **нет**, игра полностью бесплатная
3. Визуал: **псевдо-3D top-down**, милый коммерческий стиль
4. MVP: **без диалогов/сюжета**, только экшен + прогрессия
5. Арт: использовать **коммерческие ассет-паки** + кастомные доработки
6. Язык MVP: **RU only**
7. Проект ведётся в режиме solo-dev + AI


## 4) Core Loop
1) Исследуй биом → 2) Бей мобов/мини-лагеря → 3) Получай ресурсы/реликвии → 4) Улучши котика/замок → 5) Открой путь к боссу → 6) Победи босса → 7) Новый биом/механика.

## 5) World Structure
- Остров окружён водой (кот не плавает).
- 3 биома:
  - **Snow Peaks** (горы/зима)
  - **Emerald Woods** (лес/трава)
  - **Red Canyons** (пустыня/каньоны)
- Центр: **Замок кота-вампира** (база/апгрейды)
- Фракционные замки:
  - Крысиный король
  - Герцог собачки
  - Кошачий орден
- Отдельный мини-остров: **Огненный дракон** (доступ после прогрессии)

## 6) Controls
- **Virtual Stick**: движение
- **Button A (Claw)**: базовая атака (конус)
- **Button B (Dash)**: рывок/инвулн/манёвр

## 7) Combat Design
- Базовые враги: мышки (melee/swarmer/runner)
- Элитки: щитоносцы, шаманы, берсерки
- Боссы: по 1 на биом + финал (дракон)
- Система статусов (Phase 2): bleed, burn, fear

## 8) Progression
- XP + уровни
- Снаряжение: когти, плащ, амулет
- Перки: 3 ветки
  - Bloodline (урон/вампиризм)
  - Shadow (мобильность/крит)
  - Throne (защита/ауры)
- Замок-база: кузня, алхимия, трофейный зал

## 9) Content Plan (MVP → 1.0)
### MVP (4–6 недель)
- 1 остров, 3 биома (базовая версия)
- 1 тип моба + 1 элитка
- 1 босс
- Лут/апгрейды базового уровня
- iOS билд + сохранения + туториал

### Beta
- Все 3 фракции
- 3 биомных босса
- Квест-хаб в замке
- Полировка FX/SFX

### 1.0
- Дракон-остров с уникальной фазой
- Полный баланс
- Контент endgame-lite

## 10) Art Direction (Production)
- Стиль: hand-painted stylized, мягкие формы, насыщенные цвета, readable silhouettes.
- Камера: top-down с лёгким псевдо-3D (тени/высота/слои).
- **Запрет:** дешёвый векторный look, low-effort placeholders в релизе.
- Источники:
  - Свои спрайты (основа)
  - Лицензионные паки (CC0/royalty-free/коммерческие права)
- Арт-пайплайн: concept -> blockout -> polish -> in-game readability test.

## 11) QA & Visual Quality Gates
### Gameplay Gates
- Input latency < 80ms
- 60 FPS на целевых iPhone
- Dash/attack не теряют кадры в бою 20+ врагов

### Visual Gates
- Силуэт героя читается за 1 секунду на 6.1" экране
- Контраст враг/фон >= достаточный для daytime/night variants
- Единый стиль материалов (никаких «разных игр в одном кадре»)
- UI safe zones для маленьких экранов

### Production Gates
- Каждая фича: Definition of Done + smoke test
- Каждый merge: perf check + gameplay check + visual check

## 12) Team of Agents (виртуальная структура)
1. **Creative Director Agent** — лор, тон, целостность видения.
2. **Game Systems Agent** — баланс, прогрессия, экономика.
3. **Combat/AI Agent** — поведение врагов, боссы, хитбоксы.
4. **World/Level Agent** — карта, POI, pacing исследования.
5. **UX/Input Agent** — стики, кнопки, onboarding.
6. **Art Production Agent** — ассеты, анимации, VFX.
7. **Tech/Build Agent** — архитектура, perf, CI, сборки.
8. **QA Producer Agent** — тест-планы, дефекты, регресс.

## 13) Architecture (recommended)
- Core modules:
  - `Core/` (game loop, save, config)
  - `Gameplay/` (player, combat, ai)
  - `World/` (biomes, encounters, navigation)
  - `UI/` (hud, menus, touch controls)
  - `Content/` (data-driven JSON/Plist)
- Data-driven balancing (таблицы)
- Deterministic cooldown/combat timings

## 14) Monetization (optional, mobile)
- Premium buy-to-play **или** F2P cosmetic-only
- Без pay-to-win

## 15) Immediate Next Sprint
1. Vertical Slice scope freeze
2. Replace placeholder art with cohesive pack/style
3. Build boss prototype (Rat King)
4. Add quest + reward loop
5. Performance pass + crash-free session test

---
Prepared for production execution (solo-dev + AI agents).