# Salon Appointment Scheduler

Dieses Projekt ist Teil der **freeCodeCamp Zertifizierung für relationale Datenbanken**. Es handelt sich um ein interaktives Kommandozeilen-Programm (CLI), das mit einer PostgreSQL-Datenbank verknüpft ist, um Kunden, angebotene Dienstleistungen und Terminbuchungen in einem Salon zu verwalten.

## Verwendete Technologien
* **PostgreSQL:** Aufbau einer relationalen Datenbank mit den Tabellen `customers`, `services` und `appointments` (unter Verwendung von Primary Keys, Foreign Keys und `UNIQUE`-Constraints).
* **Bash / Shell Scripting:** Erstellung eines interaktiven Skripts mit Benutzereingaben (`read`), bedingten Anweisungen (`if/else`), Schleifen (`while`) und Funktionen.
* **Kommandozeilen-Schnittstelle (CLI):** Nahtlose Kommunikation zwischen dem Bash-Skript und der SQL-Datenbank im Hintergrund.

## Projekt-Features
* **Interaktives Menü:** Das Skript liest die verfügbaren Dienstleistungen dynamisch aus der Datenbank aus und präsentiert sie dem Nutzer.
* **Fehlerbehandlung:** Wenn ein Nutzer eine ungültige Dienstleistung wählt, wird das Menü automatisch neu geladen.
* **Kundenverwaltung:** Das Skript prüft anhand der Telefonnummer, ob ein Kunde bereits existiert. Neue Kunden werden automatisch mit Namen und Nummer registriert.
* **Terminbuchung:** Erstellung eines verknüpften Datensatzes in der `appointments`-Tabelle, der Kunde, Dienstleistung und Zeit kombiniert.

## Wie man das Projekt lokal ausführt

Um dieses Projekt auf deinem eigenen Rechner zu testen, benötigst du eine installierte Version von PostgreSQL und ein Bash-Terminal.

**1. Datenbank wiederherstellen:**
Nutze die bereitgestellte `.sql`-Datei, um die Datenbankstruktur samt Basis-Dienstleistungen zu laden:
\`\`\`bash
psql -U postgres < salon.sql
\`\`\`

**2. Skript ausführbar machen:**
Gib der Bash-Datei die nötigen Rechte, damit sie im Terminal ausgeführt werden kann:
\`\`\`bash
chmod +x salon.sh
\`\`\`

**3. Das Programm starten:**
Führe das Skript aus und folge den Anweisungen auf dem Bildschirm, um einen Termin zu buchen!
\`\`\`bash
./salon.sh
\`\`\`
