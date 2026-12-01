FROM node:22-alpine
WORKDIR /app

# Abhängigkeiten zuerst: diese Schicht wird gecacht,
# solange package.json und package-lock.json unverändert bleiben
COPY package*.json ./
RUN npm install

# Dann den restlichen Quellcode
COPY . .

# Vite lauscht im Dev-Modus auf Port 5173
EXPOSE 5173

# --host ist zwingend: sonst bindet Vite nur auf 127.0.0.1
# und ist von außen (anderer Container, Host) nicht erreichbar
CMD ["npm", "run", "dev", "--", "--host"]
