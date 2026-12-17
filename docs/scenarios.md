# Scénarios MITRE ATT&CK

1. **T1110 — Brute Force (`ssh_bruteforce`) :** Ingestion d'une IP source suspecte, normalisation `ioc_type=ip`, enrichissement CTI (OTX + AbuseIPDB) et escalade si le score est critique.
2. **T1059 — Command and Scripting Interpreter (`command_execution`) :** Ingestion d'un hash de fichier/binaire, normalisation `ioc_type=hash`, vérification de réputation et création d'alerte/incident.
3. **T1071 — Application Layer Protocol (`c2_beaconing`) :** Ingestion d'un domaine C2 suspect, normalisation `ioc_type=domain`, croisement CTI et validation/triage.
