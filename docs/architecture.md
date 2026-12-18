# Architecture SOAR Platform

- **SIEM / EDR:** Wazuh (ingestion d'alertes & scénarios MITRE ATT&CK)
- **Classic SOAR:** n8n (`http://localhost:5678`) — normalisation IOC, enrichissement CTI (OTX + 2e source) et routage par score de risque
- **Incident Management:** TheHive (création d'alertes/incidents & observables)
- **AI-Augmented SOAR:** Tracecat (analyse LLM & validation Human-in-the-Loop)
- **Processus & Documentation:** Modèles BPMN 2.0 dans `bpmn/` et exports de workflows dans `workflows/`

## Integration Tracecat (AI-Augmented SOAR)
- Role : analyse LLM optionnelle et validation Human-in-the-Loop en aval du routage n8n.
- Configuration : variable `TRACECAT_LLM_API_KEY` prevue dans `.env.example` (jamais committee).
