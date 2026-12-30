# SOAR Project — Wazuh / n8n / TheHive

## Architecture
- Conteneurs actifs : `soar-wazuh-manager`, `soar-thehive`, `soar-thehive-db`, `soar-n8n`.
- **01 - Alert Ingest, CTI & TheHive** (Published) : Webhook -> Code in JavaScript -> OTX Enrichment -> AbuseIPDB Check (branches Success & Error reliées vers Score & Build TheHive Alert) -> Create TheHive Alert (`/api/v1/alert`).
- **02 - CTI Decision and Routing** (Published, `v1.0-hitl-routing`) : conservé tel quel ; exécution ID#27 validée (branche `Auto Close / Archive`), branche `Wait` / HITL documentée.

## Correctifs clés
- Lecture prioritaire de `jsItem` (`Code in JavaScript`) avec repli OTX pour corriger `observables` (`ip` -> `8.8.8.8`), la description et les tags MITRE (`T1110`) sous TheHive `5.8.4-1`.

## Preuve de validation
- Alerte `~4202568` (`alert-1798563690143`, `[Wazuh] SSH Brute Force Test`, `Observables: 1`).

## Limites connues
- Licence Platinum d'essai TheHive à surveiller/renouveler.
- Pas d'objets TTP dédiés (tags MITRE utilisés).

## Preuves & Dépôt
- Captures : `captures/Screenshot from 2026-12-30 12-58-30.png`, `captures/Screenshot from 2026-12-30 12-59-00.png`
- Dossiers clés : `bpmn/`, `compose/`, `docs/`, `exports/`, `scripts/`, `traces/`, `workflows/`
- Configuration exemple : `.env.example` (aucun secret en clair)
