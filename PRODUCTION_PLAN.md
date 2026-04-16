# KittyVamp — Production Plan (Execution)

## Phase 0 — Audit (done)
- Repo cloned
- Tech baseline: SpriteKit iOS prototype exists
- Existing systems: island, biomes, virtual controls, mice combat

## Phase 1 — Vertical Slice (target depends on option)
- Playable 10-minute slice:
  - polished player controller (virtual stick + dash + claw)
  - one biome fully arted (commercial asset quality)
  - 3 enemy variants + mini-boss
  - one castle interaction + reward progression
  - SFX + juice pass

### Timeline options (question #7 clarified)
- **7 дней** — агрессивно: только core gameplay + минимальный polish
- **14 дней** — рекомендовано: стабильный vertical slice уровня "показать ребёнку и друзьям"
- **21 день** — максимально качественный slice: больше VFX, баланс и визуальная шлифовка


## Phase 2 — Content Expansion
- Full 3-biome pass
- 3 faction castles + quest chains
- Dragon island unlock condition

## Phase 3 — Production Quality
- UI polish
- balancing
- perf + memory
- testflight + telemetry

## Quality Checklist
- [ ] 60 FPS on target iPhone
- [ ] touch controls comfortable one-hand
- [ ] art cohesion score >= 8/10
- [ ] no blocker bugs in 30-min run

## Branch policy
- `main` stable
- `feat/*` feature branches
- PR template: goal, test steps, perf impact, screenshots
