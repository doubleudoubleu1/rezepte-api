-- =====================================================================
--  02-seed.sql — Rezepte-API, Tag 11 (db-init)
--  Nur die Beispieldaten: die drei INSERTs aus der schema.sql.
--  Läuft beim ersten Start (leeres Volume) als ZWEITES Init-Script —
--  alphabetisch NACH 01-tables.sql, die Tabellen müssen schon stehen.
--
--  Reihenfolge: erst rezepte + zutaten, DANN die Verknüpfungen
--  (sonst zeigen die Foreign Keys ins Leere).
--  Die ids bei rezepte/zutaten nicht mitgeben — SERIAL vergibt sie.
-- =====================================================================

-- 1) Rezepte: die zwei aus Woche 1 + ein eigenes
INSERT INTO rezepte (titel, minuten, portionen, vegetarisch) VALUES
    ('Spaghetti Carbonara',   20, 2, FALSE),
    ('Linsen-Curry',          35, 4, TRUE),
    ('Omelette mit Zwiebeln', 10, 1, TRUE);              -- eigenes Rezept

-- 2) Zutaten: jede nur einmal!
INSERT INTO zutaten (name) VALUES
    ('Spaghetti'),
    ('Ei'),
    ('Speck'),
    ('Linsen'),
    ('Kokosmilch'),
    ('Zwiebel'),
    ('Milch');

-- 3) Verknüpfungen: welche Zutat (mit welcher Menge) gehört in welches Rezept?
--    ids:  rezepte 1 = Carbonara, 2 = Curry, 3 = Omelette
--          zutaten 1..7 in der Reihenfolge von oben
--    Ei (2) und Zwiebel (6) werden im Omelette WIEDERVERWENDET —
--    genau dafür ist die Zwischentabelle da.
INSERT INTO rezept_zutaten (rezept_id, zutat_id, menge) VALUES
    (1, 1, '200 g'),    -- Carbonara: Spaghetti
    (1, 2, '2 Stück'),  -- Carbonara: Ei
    (1, 3, '100 g'),    -- Carbonara: Speck
    (2, 4, '250 g'),    -- Curry: Linsen
    (2, 5, '400 ml'),   -- Curry: Kokosmilch
    (2, 6, '1 Stück'),  -- Curry: Zwiebel
    (3, 2, '2 Stück'),  -- Omelette: Ei (wiederverwendet)
    (3, 6, '1 Stück'),  -- Omelette: Zwiebel (wiederverwendet)
    (3, 7, '50 ml');    -- Omelette: Milch
