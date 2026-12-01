import { useEffect, useState } from 'react'
import './App.css'

function App() {
  const [rezepte, setRezepte] = useState([])
  const [ausgewaehlt, setAusgewaehlt] = useState(null)
  const [zutaten, setZutaten] = useState([])
  const [fehler, setFehler] = useState('')

  // Liste aller Rezepte laden (einmal beim Start)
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

  // Zutaten des ausgewählten Rezepts laden (bei Auswahl/Wechsel)
  useEffect(() => {
    if (!ausgewaehlt) return
    fetch(`/api/recipes/${ausgewaehlt.id}`)
      .then((antwort) => {
        if (!antwort.ok) throw new Error('HTTP ' + antwort.status)
        return antwort.json()
      })
      .then((rezept) => setZutaten(rezept.zutaten ?? []))
      .catch((err) => setFehler(String(err)))
  }, [ausgewaehlt])

  if (ausgewaehlt) {
    return (
      <main className="app">
        <button type="button" className="zurueck" onClick={() => setAusgewaehlt(null)}>
          &larr; Zur&uuml;ck zur Liste
        </button>
        <h1>{ausgewaehlt.titel}</h1>
        <p className="meta">
          {ausgewaehlt.minuten} Min, {ausgewaehlt.portionen} Portionen
        </p>
        {fehler && <p className="fehler">{fehler}</p>}
        <h2>Zutaten</h2>
        <ul className="zutaten">
          {zutaten.map((z) => (
            <li key={z.name}>
              <span className="name">{z.name}</span>
              <span className="menge">{z.menge}</span>
            </li>
          ))}
        </ul>
      </main>
    )
  }

  return (
    <main className="app">
      <h1>Rezepte</h1>
      {fehler && <p className="fehler">{fehler}</p>}
      <div className="karten">
        {rezepte.map((r) => (
          <button
            key={r.id}
            type="button"
            className="karte"
            onClick={() => setAusgewaehlt(r)}
          >
            <h2>{r.titel}</h2>
            <p>
              {r.minuten} Min, {r.portionen} Portionen
            </p>
          </button>
        ))}
      </div>
    </main>
  )
}

export default App
