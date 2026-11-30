-- =====================================================================
--  01-tables.sql — Rezepte-API, Tag 11 (db-init)
--  Nur das Schema: die drei CREATE TABLE aus der schema.sql.
--  Läuft beim ersten Start (leeres Volume) als ERSTES Init-Script.
--
--  n:m-Beziehung  rezepte -> rezept_zutaten -> zutaten
--  über die Zwischentabelle rezept_zutaten gelöst:
--    - eine Zutat (z. B. "Mehl") existiert nur EINMAL in zutaten
--    - dieselbe Zutat darf in vielen Rezepten vorkommen
--    - die Menge hängt an der VERKNÜPFUNG (rezept_zutaten.menge),
--      NICHT an der Zutat: "Mehl" hat keine Menge,
--      "Mehl in diesem Rezept" schon ("200 g")
--
--  Alle CREATE TABLE tragen IF NOT EXISTS => Datei mehrfach ausführbar.
--  Reihenfolge: erst rezepte + zutaten, dann rezept_zutaten
--  (die Foreign Keys brauchen ihre Zieltabellen).
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1) rezepte — das Rezept-Modell aus Woche 1
--    + eigene Spalten: vegetarisch und erstellt_am
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS rezepte (
    id          SERIAL       PRIMARY KEY,                -- wird automatisch vergeben
    titel       VARCHAR(255) NOT NULL,
    minuten     INT,
    portionen   INT,
    vegetarisch BOOLEAN      NOT NULL DEFAULT FALSE,
    erstellt_am TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

-- ---------------------------------------------------------------------
-- 2) zutaten — jede Zutat genau einmal, wird in vielen Rezepten genutzt
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS zutaten (
    id   SERIAL       PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE                    -- "Mehl" gibt es nie doppelt
);

-- ---------------------------------------------------------------------
-- 3) rezept_zutaten — Zwischentabelle, löst die n:m-Beziehung auf
--    Primärschlüssel aus BEIDEN Spalten: dieselbe Zutat kann im
--    selben Rezept nicht zweimal landen.
--    ON DELETE CASCADE: Rezept gelöscht => seine Verknüpfungen
--    verschwinden automatisch, die Zutaten selbst bleiben bestehen.
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS rezept_zutaten (
    rezept_id INT NOT NULL REFERENCES rezepte (id) ON DELETE CASCADE,
    zutat_id  INT NOT NULL REFERENCES zutaten (id),
    menge     VARCHAR(100),
    PRIMARY KEY (rezept_id, zutat_id)
);
