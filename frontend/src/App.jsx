import { useEffect, useState } from 'react'
import './App.css'

function App() {
  const [rezepte, setRezepte] = useState([])
  const [fehler, setFehler] = useState('')

  useEffect(() => {
    // "/api/recipes": der Präfix /api wird vom Vite-Proxy (vite.config.js)
    // an die API weitergeleitet und dort wieder abgeschnitten.
    // Kein CORS-Problem, weil der Browser nur localhost:5173 sieht.
    fetch('/api/recipes')
      .then((antwort) => {
        if (!antwort.ok) throw new Error('HTTP ' + antwort.status)
        return antwort.json()
      })
      .then((daten) => setRezepte(daten))
      .catch((err) => setFehler(String(err)))
  }, [])

  return (
    <main className="app">
      <h1>Rezepte</h1>
      {fehler && <p className="fehler">{fehler}</p>}
      <ul className="rezeptliste">
        {rezepte.map((r) => (
          <li key={r.id}>
            {r.titel} &mdash; {r.minuten} Min, {r.portionen} Portionen
          </li>
        ))}
      </ul>
    </main>
  )
}

export default App
