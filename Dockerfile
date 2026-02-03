# 1. Alegem imaginea de bază.
# Folosim o versiune 'light' de Linux (Alpine) ca să fie containerul cât mai mic.
# Un DevOps bun se uită mereu la dimensiunea imaginii.
FROM alpine:latest

# 2. Instalăm dependențele necesare.
# Scriptul nostru are nevoie de Bash și Curl. Alpine nu le are standard pe toate.
# --no-cache înseamnă că nu păstrăm fișierele temporare de instalare (economisim spațiu).
RUN apk add --no-cache bash curl

# 3. Setăm folderul de lucru în interiorul containerului.
WORKDIR /app

# 4. Copiem scriptul nostru de pe Host (PC-ul tău) în Container.
COPY monitor.sh .

# 5. Îi dăm drepturi de execuție în interiorul containerului.
RUN chmod +x monitor.sh

# 6. Comanda care rulează când pornește containerul.
CMD ["./monitor.sh"]
