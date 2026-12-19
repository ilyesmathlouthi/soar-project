# Architecture SOAR Platform

- **Classic SOAR :** n8n (`http://localhost:5678`) — normalisation IOC, enrichissement CTI (OTX + 2e source) et routage par score de risque.
- **AI-Augmented SOAR :** Tracecat (analyse LLM & validation Human-in-the-Loop).
- **SIEM / EDR :** Wazuh Manager + agents hôtes.
- **Gestion des incidents :** TheHive (`http://localhost:9000`).

## Intégration Tracecat (AI-Augmented SOAR)

Définition de workflow associée : `workflows/03-tracecat-ai-hitl.json` et exemple de payload : `docs/examples/tracecat-triage-payload.json`.

## Schéma d'architecture (flux de bout en bout)

```mermaid
flowchart LR
  Host[Hôte surveillé + Agent Wazuh] --> WM[Wazuh Manager]
  WM --> N8N[n8n SOAR - Workflows 01 & 02]
  N8N --> OTX[AlienVault OTX]
  N8N --> ABUSE[AbuseIPDB / 2e source]
  N8N -->|Score critique / HITL| TC[Tracecat AI + Validation Humaine]
  TC --> TH[TheHive - Incidents]
  N8N --> TH
```

## Installation de l'agent Wazuh sur l'hôte (procédure séparée)

1. Installer le paquet `wazuh-agent` sur la machine hôte cible (hors conteneur SOAR).
2. Configurer `<address>` vers l'IP du `wazuh-manager` (ports `1514/tcp` et `1515/tcp` pour l'enrôlement).
3. Activer et démarrer le service (`systemctl enable --now wazuh-agent`) puis vérifier l'état `Active` dans le manager.
