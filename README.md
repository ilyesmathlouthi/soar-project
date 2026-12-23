# SOAR Platform (`soar-ubuntu-24`)

## Stack active
- **n8n** (`http://localhost:5678`) : ingestion webhook, normalisation IOC, enrichissement CTI et routage
- **TheHive** (`http://localhost:9000`) + **MongoDB 7** (`healthy`) : gestion d'alertes et d'incidents
- **Wazuh Manager** (`4.9.0`, `mem_limit: 1g`) : ingestion SIEM/EDR (`1514`, `1515`, `55000`)
- **Tracecat** : documenté dans `docs/architecture.md` avec contrat d'exemple dans `docs/examples/tracecat-triage-payload.json`

## Commandes clés
- État des services : `docker compose -f compose/docker-compose.yml ps`
- Simulation d'alertes : `./scripts/simulate-alerts.sh`
- Validation BPMN : `python3 -c "import xml.etree.ElementTree as ET; ET.parse('bpmn/soar-triage.bpmn')"`

## Sécurité
- Copier `.env.example` vers `.env` en local ; ne jamais committer `.env` ni de clés API.
## Preuves & Livrables
- Workflows : `workflows/01-alert-ingest-normalize.json`, `workflows/02-cti-decision-routing.json`, `workflows/03-tracecat-ai-hitl.json`
- BPMN & architecture : `bpmn/soar-triage.bpmn`, `docs/bpmn-patterns.md`, `docs/architecture.md`
- Traces : `traces/scenarios-run.log`
- Captures d'exécution :
  - ![01 - Alert Ingest](docs/01-Alert%20ingest.png)
  - ![02 - CTI & HITL](docs/02-cti.png)

- Note Wazuh : les tentatives de reconnexion vers `wazuh.indexer:9200` dans les logs sont attendues dans cette stack allégée (pas d'indexeur dédié déployé ; le flux SOAR repose sur `n8n` et `TheHive`).

## Périmètre & transparence (conformité cahier des charges)
- **BPMN 2.0 :** `bpmn/soar-triage.bpmn` (vue globale), `bpmn/01-alert-ingest.bpmn` et `bpmn/02-cti-hitl.bpmn` ; patterns détaillés dans `docs/bpmn-patterns.md`.
- **CTI :** double source confirmée dans `workflows/01-alert-ingest-normalize.json` (AlienVault OTX + AbuseIPDB) avec création d'alerte TheHive.
- **Tracecat / HITL :** `workflows/03-tracecat-ai-hitl.json` documente le contrat/porte HITL (pas de moteur Tracecat complet déployé dans cette VM).
- **EDR / Wazuh :** agent `000 (Active/Local)` uniquement (pas d'agent hôte distant déployé ; ingestion webhook/labo).
- **Traces :** voir `traces/scenarios-run.log` et `traces/scenarios-detail.log`.

## Matrice de conformité cahier des charges
| Exigence | Statut | Preuve dans le dépôt |
| --- | --- | --- |
| EDR / SIEM (Wazuh) | Partiel (agent local `000`, pas d'agent distant) | `README.md`, `traces/e2e-check.log` |
| SOAR classique (2 workflows + BPMN) | OK | `workflows/01-*.json`, `workflows/02-*.json`, `bpmn/*.bpmn`, `docs/bpmn-patterns.md` |
| SOAR IA / HITL (Tracecat) | Contrat / stub documenté | `workflows/03-tracecat-ai-hitl.json`, `docs/examples/tracecat-triage-payload.json` |
| CTI (OTX + 2e source) | OK | `workflows/01-alert-ingest-normalize.json` (OTX + AbuseIPDB) |
| Incidents | OK | `workflows/01-alert-ingest-normalize.json` (TheHive), `docs/01-Alert ingest.png` |
| 3 scénarios MITRE + traces | OK | `T1110`, `T1059`, `T1071` dans `docs/scenarios.md` & `traces/scenarios-*.log` |
| Reproductibilité Docker Compose | OK | `compose/docker-compose.yml`, `.env.example` |
