# Runbook SOAR (`soar-ubuntu-24`)

## Services & ports
- n8n : `http://localhost:5678` (`soar-n8n`)
- TheHive : `http://localhost:9000` (`soar-thehive` + `soar-thehive-db` MongoDB 7 `rs0`)
- Wazuh Manager : `1514/tcp`, `1515/tcp`, `55000/tcp`, `514/udp` (`soar-wazuh-manager`, `mem_limit: 1g`)

## Vérification rapide
1. État Docker : `docker compose -f compose/docker-compose.yml ps`
2. Simulation d'alertes : `./scripts/simulate-alerts.sh`
3. Validation BPMN : `python3 -c "import xml.etree.ElementTree as ET; ET.parse('bpmn/soar-triage.bpmn')"`
4. Audit secrets : `grep -rnE "AIza|sk-|tvly-|pplx-|gsk_|xoxb-|ghp_|Bearer " workflows/ traces/ || echo "OK"`

## Archive de remise
- Fichier : `/home/ilyes/soar-project-release.tar.gz` (exclut `.git` et `.env`)
