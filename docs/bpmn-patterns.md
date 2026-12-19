# Patterns BPMN 2.0 — Plateforme SOAR

Référence : `bpmn/soar-triage.bpmn` couvrant les workflows `01-alert-ingest-normalize.json`, `02-cti-decision-routing.json` et `03-tracecat-ai-hitl.json`.

1. **Message / Webhook Start Event (`Start_AlertIngest`)** : déclenchement événementiel à la réception d'une alerte SIEM/SOAR.
2. **Data Normalization Task (`Task_NormalizeIOC`)** : standardisation des IOC (`ip`, `hash`, `domain`) et rattachement MITRE ATT&CK.
3. **Multi-Source Enrichment (`Task_EnrichCTI`)** : corrélation croisée OTX + seconde source CTI (AbuseIPDB / Cortex).
4. **Exclusive Gateway (`Gateway_RiskScore`)** : routage déterministe selon le score de risque vers escalade ou journalisation.
5. **Human-in-the-Loop / User Task (`Task_TracecatReview`)** : validation humaine obligatoire avant toute action à fort impact.
