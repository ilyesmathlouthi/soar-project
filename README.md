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
