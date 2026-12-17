#!/usr/bin/env bash
set -euo pipefail

WEBHOOK_URL="${1:-http://localhost:5678/webhook/alert-ingest}"

curl -s -X POST "$WEBHOOK_URL" -H "Content-Type: application/json" \
  -d '{"alert_id":"sim-t1110-01","mitre_technique":"T1110","src_ip":"185.220.101.1","scenario":"ssh_bruteforce"}'; echo ""

curl -s -X POST "$WEBHOOK_URL" -H "Content-Type: application/json" \
  -d '{"alert_id":"sim-t1059-01","mitre_technique":"T1059","hash":"44d88612fea8a8f36de82e1278abb02f","scenario":"command_execution"}'; echo ""

curl -s -X POST "$WEBHOOK_URL" -H "Content-Type: application/json" \
  -d '{"alert_id":"sim-t1071-01","mitre_technique":"T1071","domain":"evil-c2.example.com","scenario":"c2_beaconing"}'; echo ""
