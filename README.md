# Kids-OS – Updates

Hier liegen die **Updates** für Kids-OS, ein Computer-System für Kinder von 5 bis 12 Jahren.
Das Installations-Image (ISO) gibt es hier nicht.

## Wie kommen Updates auf den PC?

- Jeder Kids-OS-PC schaut regelmäßig hier nach, ob es eine neue Version gibt. **Installiert wird dabei nichts.**
- Gibt es ein Update, sehen es alle: Die Kinder bekommen auf ihrer Startseite den Hinweis
  „Es gibt etwas Neues für Kids-OS! Sag Mama oder Papa Bescheid.“, die Eltern eine Meldung auf ihrem Desktop.
- Installieren können nur Eltern: **Eltern-Menü → „Kids-OS aktualisieren“** (mit dem Eltern-Passwort).
- Jedes Update ist mit dem Kids-OS-Schlüssel unterschrieben. Der PC nimmt nur Updates an, deren Unterschrift stimmt.

## Älterer Kids-OS-PC ohne „Kids-OS aktualisieren“?

Einmalig als Eltern am Eltern-Desktop ein Terminal öffnen und diese Zeile einfügen:

```
wget -qO- https://raw.githubusercontent.com/Ladival/Kids-OS/main/nachruesten.sh | sudo bash
```

Danach kommen alle weiteren Updates über das Eltern-Menü.

## Inhalt

- `update/manifest` und `update/manifest.sig` – aktuelle Version, Prüfsummen, Unterschrift
- `update/kern-….tar.gz` – Kids-OS selbst (Programme, Seiten, Einstellungen)
- `update/programmieren-….tar.gz` – die Block-Programmier-App für 8–12 Jahre
- `nachruesten.sh` – rüstet die Update-Funktion auf älteren Kids-OS-PCs nach

## Lizenzen

Die Programmier-App ist die unveränderte Scratch-GUI 5.3.0 der Scratch Foundation
(AGPL-3.0, Quelltext: https://github.com/scratchfoundation/scratch-gui, Version 5.3.0; Lizenztext im Paket).
Kids-OS tauscht beim Einrichten nur die Start-Figur aus. „Scratch“ und die Scratch-Katze sind Marken der
Scratch Foundation; Kids-OS ist kein Produkt der Scratch Foundation und verwendet weder Namen noch Logo noch Katze.
React 16.14 (MIT-Lizenz).

Die Vorlese-Stimme lädt jeder PC nach dem Update im Hintergrund direkt von https://github.com/rhasspy/piper (Releases, mit Prüfsumme):
Piper (MIT-Lizenz) mit den Stimmen „Thorsten“ (Deutsch, von https://huggingface.co/rhasspy/piper-voices) und „Kathleen“ (Englisch), beide CC0.

## Was ist neu

**1.18** – Kugelflitzer rollt von unten nach oben
- Die Bahn läuft jetzt senkrecht: Flitzi rollt von unten nach oben, lenken mit ← → oder den Knöpfen unten
- Die Bahn ist breiter (gut ein Drittel mehr Platz zum Ausweichen)
- Sonst alles wie in 1.17: 10 Level, Musik, Bestenliste, Stimme „Thorsten“

**1.17** – Kugelflitzer mit 10 Leveln und Musik, neue klare Vorlese-Stimme
- Kugelflitzer: Die Bahn läuft jetzt waagerecht von links nach rechts (Ansicht von oben); lenken mit ↑ ↓ oder den Knöpfen links. Flitzi muss auf der Bahn bleiben
- 10 Level, jedes schwerer: Blumenwiese, Sonnenstrand, Bauernhof, Eiswelt (rutschig), Dschungel, Süßigkeitenland, Unterwasser, Wüste, Vulkan, Sternenhimmel
- Enge Stellen, wandernde Hindernisse, Löcher; nach jedem Level gibt es ein Herz zurück
- „Gemütlich“ mit Geländer, „Flott“ ohne (wer runterrollt, verliert ein Herz)
- Eigene Hintergrundmusik, die mit jedem Level schneller wird; Musik-Knopf zum Ausschalten
- Neue Vorlese-Stimme „Thorsten“ (Piper, mittlere Qualität, CC0): viel klarer und natürlicher statt Roboter-Klang. Sie wird nach dem Update im Hintergrund geladen (ca. 63 MB von huggingface.co, mit Prüfsumme); bis dahin liest die alte Stimme vor

**1.16** – Neues Spiel: Kugelflitzer
- Unter „Spiele“: Flitzi, die kleine Kugel, rollt über eine kurvige Bahn. Mit den Pfeiltasten (oder den Knöpfen am Bildschirm) lenken, Hindernissen und Löchern ausweichen, Sterne sammeln
- 3 Level (Blumenwiese, Sonnenstrand, Sternenhimmel), jedes schneller als das davor
- Zwei Tempi: „Gemütlich“ (5 bis 8 Jahre, 5 Herzen) und „Flott“ (8 bis 12 Jahre, 3 Herzen)
- Bestenliste mit Name und Punkten (die besten 10 je Tempo), gespeichert auf dem PC

**1.15** – Update hängt nicht mehr an der Vorlese-Stimme
- Die Vorlese-Stimme (ca. 140 MB) wird jetzt im Hintergrund geladen; das Update im Eltern-Menü ist schnell fertig
- Abgebrochene Downloads werden fortgesetzt statt neu begonnen, höchstens 20 Minuten am Stück; klappt es nicht, versucht Kids-OS es beim nächsten Update-Check (alle 6 Stunden) wieder
- Bis die Stimme da ist, liest die alte Stimme vor
- Enthält auch Update 1.14

**1.14** – Kindersicherung dichter gemacht (Sicherheits-Update)
- Kinder bekommen immer die Kids-OS-Oberfläche, auch wenn am Anmeldebildschirm eine andere Sitzung (z. B. „Xubuntu“) gewählt wird
- Kinder können sich nicht mehr an der Text-Konsole (Strg+Alt+F3) anmelden; dort gab es eine Befehlszeile ohne Zeitlimit
- Den normalen Firefox der Eltern (ohne Filter) können Kinder nicht mehr starten, nur ihre eigene gesperrte Version
- Firefox der Kinder: Proxy-Einstellungen gesperrt (damit ließ sich der Familienfilter umgehen)
- Kein „Wiederherstellungsmodus“ mehr im versteckten Startmenü (öffnete ohne Passwort eine Befehlszeile mit allen Rechten)
- „Eltern-Passwort ändern“ ändert nie mehr aus Versehen das Passwort eines Kindes (bei PCs ohne Konto „eltern“)
- Updates: ältere Versionen werden nicht installiert; entpackte Dateien gehören immer dem System
- Vorlesen mit der Ersatz-Stimme: Sätze, die mit „-“ beginnen, werden richtig vorgelesen

**1.13** – Mehr Lernspiele für 8 bis 12 Jahre
- Neues Fach **🔬 Wissen**: Tiergruppen, Unser Körper, Planeten und Weltall, Länder und Erdteile
- Zahlen: Römische Zahlen, Große Zahlen bis 1 Million
- Mathe: Brüche, Geld und Maßeinheiten
- Deutsch: Vergangenheit, Richtig geschrieben?, Gegenteile (ab 7)
- Englisch: Kleine Sätze, Tage und Monate
- Uhr: Mit Zeit rechnen (Uhrzeit später, wie lange dauert es?)
- Bei vielen Stufen zeigt die Auswahl zwei Spalten

**1.12** – Freundlichere Vorlese-Stimme
- Beim Lernen und in den Spielen liest jetzt eine natürliche, kindlich-freundliche Stimme vor statt der Roboter-Stimme
- Deutsch und Englisch, funktioniert ohne Internet; schon einmal gesagte Sätze kommen sofort
- Beim Update wird die Stimme einmalig geladen (ca. 140 MB). Ohne Internet bleibt die alte Stimme, bis zum nächsten Update

**1.11** – Wer ist am Computer?
- Neuer Anmeldebildschirm im Kids-OS-Look: **„Wer ist am Computer?“** – jedes Kind tippt auf sein Tier-Bild und ist drin (mit Passwort: freundliche Passwort-Frage)
- Eltern melden sich dort über **🔒 Eltern** an; Ausschalten und Neustart gibt es auch
- Neuer Knopf **👫 Kind wechseln** auf der Startseite (und bei „Zeit ist um“), sobald es mehr als ein Kind gibt: abmelden, und das nächste Kind wählt sich
- Eltern-Menü: **Name und Bild** – für jedes Kind ein Tier aussuchen; **Beim Einschalten** → „Fragen: Wer ist am Computer?“ oder direkt in Kids-OS von einem Kind
- Wird ein zweites Kind angelegt, fragt das Eltern-Menü, ob beim Einschalten gefragt werden soll
- Beim Update wird einmalig ein kleines Paket für den Anmeldebildschirm geladen. Klappt etwas nicht, kommt automatisch der bisherige Anmeldebildschirm

**1.10** – Mehr Spiele
- Neue Kachel **🎲 Spiele** auf der Startseite (offline, für alle Kinder): Memory (6, 8 oder 12 Paare), Drei gewinnt (gegen den Roboter oder zu zweit), Ballons platzen (auch: Zahlen der Reihe nach) und Farben merken
- **Lernen** hat drei neue Fächer: 🕒 Uhr (volle Stunden bis auf 5 Minuten genau), 🧠 Knobeln (Muster, Was passt nicht?, Zahlenreihen, Bilder-Rätsel) und 🌍 Welt & Natur (Tierlaute, Wo lebt das Tier?, Tage/Monate/Jahreszeiten, Hauptstädte)
- Neue Stufen: Mathe „Verdoppeln und Halbieren“, Deutsch „Was reimt sich?“ und „Mehrzahl“
- Stufen werden nach Alter sortiert angezeigt; auch in den Spielen gibt es Sterne

**1.9** – Passwort-Abfrage im Kids-OS-Look
- Das Fenster für das Eltern-Passwort (vor dem Eltern-Menü, bei „mehr Zeit geben“ und am Eltern-Desktop) hat jetzt das Kids-OS-Design statt des Linux-Fensters
- Falsches Passwort: freundlicher Hinweis, gleich noch einmal versuchen; mit 👁️ lässt sich das Passwort zum Prüfen anzeigen
- Gilt ab dem nächsten Anmelden. Falls etwas fehlt, kommt automatisch wieder das alte Fenster

**1.8** – Eltern-Menü im Kids-OS-Look
- Das Eltern-Menü sieht nicht mehr wie ein Linux-Programm aus: bunte Kacheln, sortiert nach Kinder, Zeit, Internet und Computer
- Alle Fenster darin (Fragen, Auswahl, Eingaben) haben das Kids-OS-Design
- Kind anlegen in einem Schritt (Name, Alter, mit oder ohne Passwort), Zeitlimit mit + und − statt Eintippen
- Webseiten bearbeiten als übersichtliche Liste mit „Seite hinzufügen“ und Papierkorb statt Textdatei
- Neues Update wird im Menü mit „NEU“ markiert

**1.7** – Videos und ganzes Internet in Firefox
- Alle Internetseiten öffnen jetzt in Firefox (nicht nur Spiele) – mit derselben Kindersicherung
- Videos z. B. bei KiKA spielen jetzt ab (Video-Bausteine wie H.264 werden mitinstalliert)
- Hinweis: Im Modus „Nur freigegebene Seiten“ werden eingebettete Inhalte von anderen Adressen blockiert; die Adresse kann im Eltern-Menü freigegeben werden

**1.6** – Zeit verlängern, wenn sie abgelaufen ist
- Ist die Bildschirmzeit um (auch direkt nach dem Einschalten), zeigt Kids-OS „Zeit ist um“ statt abzumelden
- Dort: „Eltern: mehr Zeit geben“ mit Eltern-Passwort (15 Min. bis 2 Std., auch nach der erlaubten Uhrzeit, gilt nur für heute)
- Eltern-Menü: neuer Eintrag „Heute mehr Zeit geben“, nur noch ein Knopf zum Schließen

**1.5** – Firefox für Spiele und Internet
- Spiele (z. B. das 31er) öffnen in Firefox, bei „Gefiltertes Internet“ auch alle Webseiten
- Firefox kommt aus der offiziellen Mozilla-Paketquelle und bekommt automatisch Sicherheits-Updates
- Jedes Kind hat eine eigene, gesperrte Firefox-Version: Familienfilter, nur erlaubte Seiten, keine Add-ons, kein Privatmodus
- Beim Update wird Firefox einmalig geladen (ca. 95 MB)

**1.4** – Webseiten laden schneller
- Kinderschutz-Filter fragt beide Filter-Server gleichzeitig und merkt sich geprüfte Seiten 7 Tage

**1.3** – Neustart-Knopf repariert, Grafik für alle gängigen Karten
- „🔄 Neustart“ startet den PC wirklich neu (vorher lief nach dem Update noch der alte Startbildschirm)
- Nach jedem Update lädt sich der Startbildschirm selbst neu, Neues gilt sofort
- Automatisch passend: Intel und AMD mit voller Grafikbeschleunigung, NVIDIA beschleunigt, sonst sicherer Modus
- Prozessor auf „flott“ (am Laptop-Akku sparsamer)

**1.2** – Neustart-Knopf und schnelleres Laden
- Neuer Knopf „🔄 Neustart“ neben „Tschüss“
- Eltern-Menü hat einen Knopf „❌ Eltern-Menü schließen“
- Lernspiele und Programmier-App werden nach dem Start leise vorgeladen und öffnen dann schneller
- Webseiten und Spiele: Zwischenspeicher an, Grafikkarte wird auch bei NVIDIA genutzt
- Eltern-Menü → Grafik zeigt die erkannte Grafikkarte

**1.1** – Kids-OS startet und läuft schneller
- Grafikkarte wird genutzt, wenn sie es kann (Intel/AMD); sonst sicherer Modus. Umschalten: Eltern-Menü → Grafik
- Lernspiele (GCompris) starten auch ohne schnelle Grafikkarte flott
- Unnötige Hintergrund-Dienste aus, Ubuntu-Updates laufen erst später und ganz leise im Hintergrund
- Komprimierter Arbeitsspeicher (zram), weniger Speicherverbrauch
- Kleineres Update: die Programmier-App wird nicht noch einmal geladen
