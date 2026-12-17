# Architecture SOAR Platform

- **SIEM / EDR:** Wazuh (ingestion d'alertes & scénarios MITRE ATT&CK)
- **Classic SOAR:** n8n (`http://localhost:5678`) — normalisation IOC, enrichissement CTI (OTX + 2e source) et routage par score de risque
- **Incident Management:** TheHive (création d'alertes/incidents & observables)
- **AI-Augmented SOAR:** Tracecat (analyse LLM & validation Human-in-the-Loop)
- **Processus & Documentation:** Modèles BPMN 2.0 dans `bpmn/` et exports de workflows dans `workflows/`
