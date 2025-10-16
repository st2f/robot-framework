FROM python:3.11-slim

# 1. Installer dépendances système nécessaires à Playwright
RUN apt-get update && apt-get install -y \
    wget unzip curl gnupg libnss3 libatk-bridge2.0-0 \
    libxkbcommon0 libgtk-3-0 libgbm1 libasound2 \
    && rm -rf /var/lib/apt/lists/*

# 2. Installer Node.js + npm (requis pour playwright)
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
    && apt-get install -y nodejs

# 3. Installer Robot Framework + Browser + RequestsLibrary
RUN pip install --no-cache-dir robotframework-browser robotframework-requests \
    && rfbrowser init

# 4. Créer un dossier de travail
WORKDIR /tests

# 5. Point d'entrée par défaut
ENTRYPOINT ["robot"]
