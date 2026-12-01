import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    host: true, // im Container erreichbar machen (wird auch per --host gesetzt)
    proxy: {
      // Alle Requests auf /api/* werden vom Vite-Server weitergeleitet …
      '/api': {
        // … an die API. "api" ist der Service-Name aus docker-compose.yml –
        // innerhalb des Compose-Netzes ist localhost NICHT die API,
        // sondern der Vite-Container selbst!
        target: 'http://api:3000',
        changeOrigin: true,
        // Den /api-Präfix abschneiden, damit die API die Pfad kennenlernt,
        // die sie selbst kennt: /api/recipes  ->  /recipes
        rewrite: (path) => path.replace(/^\/api/, ''),
      },
    },
  },
})
