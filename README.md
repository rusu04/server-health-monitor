# Automated Server Health Monitor 🚀

Un sistem de monitorizare lightweight pentru servere Linux, containerizat cu Docker.
Verifică automat resursele (CPU, RAM, Disk) și trimite alerte în timp real pe Discord.

## 🛠 Tehnologii Folosite
- **Bash Scripting**: Automatizare și logică de verificare.
- **Docker**: Containerizare pentru portabilitate (Alpine Linux based).
- **Discord Webhooks**: Sistem de alertare ChatOps.

## 💻 Cum se instalează
1. Clonează repo-ul.
2. Adaugă Webhook-ul tău în `monitor.sh`.
3. Construiește imaginea:
   ```bash
   docker build -t server-monitor .
