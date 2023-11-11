# Ikke færdigt

### Opsætning af GitHub Webhook:

1. Gå til dit GitHub-repositorium og naviger til "Indstillinger" > "Webhooks".
2. Klik på "Tilføj webhook".
3. Indstil "Payload URL" til at pege på din EC2-instans med en specifik port og sti (http://din-ec2-offentlige-ip:port/webhook).
4. Vælg "application/json" som indholdstype.
5. Vælg "Kun push-hændelsen".
6. Sørg for at "Aktiv" afkrydsningsfeltet er valgt, og tilføj webhooket.

### Kør setup-webhook-listener.sh scrip
