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

## Lokale Installation & Nutzung

Um dieses Projekt auf deinem eigenen Rechner zu testen, benötigst du ein Terminal (Bash) und eine lokal installierte **PostgreSQL**-Datenbank.

### 1. Repository klonen
```bash
git clone https://github.com/VanessaPoehl/fcc-salon-appointment-scheduler
cd fcc-salon-appointment-scheduler
```

### 2. Datenbank wiederherstellen
Nutze die bereitgestellte `.sql`-Datei, um die Datenbankstruktur samt Basis-Dienstleistungen zu laden.

**Linux / macOS / Git Bash:**
Im Idealfall hast du den Pfad zu PostgreSQL in deinen System-Umgebungsvariablen hinterlegt. Dann funktioniert dieser Standardbefehl:
```bash
psql -U postgres -f salon.sql
```

**Windows (PowerShell):**
Falls `psql` nicht direkt gefunden wird, nutze den absoluten Pfad zur PostgreSQL-Installation (passe die Versionsnummer – z. B. 15, 16, 17 oder 18 – entsprechend an):
```powershell
& "C:\Program Files\PostgreSQL\<DEINE_VERSION>\bin\psql.exe" -U postgres -f salon.sql
```

### 3. Skript ausführbar machen und starten

**Unter Linux / macOS / Git Bash:**
```bash
chmod +x salon.sh
./salon.sh
```

**Unter Windows (PowerShell):**
```powershell
bash salon.sh
```

---

## Troubleshooting für lokale Setups (Windows)

**1. "psql: command not found" im Skript**
Da das Bash-Skript den globalen `psql`-Befehl nutzt, muss dein Terminal wissen, wo PostgreSQL installiert ist.
*Lösung:* Füge den Pfad temporär zu deiner Terminal-Sitzung hinzu (passe die Versionsnummer an):
```bash
export PATH=$PATH:"/c/Program Files/PostgreSQL/18/bin"
```

**2. Das Skript fragt ununterbrochen nach dem Datenbank-Passwort**
Wenn deine lokale PostgreSQL-Installation passwortgeschützt ist, blockiert `psql` das Skript, da es bei jeder Datenbankabfrage nach dem Passwort verlangt.
*Lösung:* Speichere das Passwort temporär für deine aktuelle Terminal-Sitzung. Führe dazu (z. B. in der Git Bash) aus:
```bash
export PGPASSWORD="dein_passwort"
```

**3. Skript wirft Syntax-Fehler oder verhält sich merkwürdig (CRLF vs LF)**
Windows verwendet standardmäßig `CRLF` für Zeilenumbrüche, während Bash-Skripte `LF` erwarten. 
*Lösung:* Öffne die Datei `salon.sh` in deinem Code-Editor (z. B. VS Code), klicke unten rechts in der Statusleiste auf `CRLF` und ändere es zu **`LF`**. Speichere die Datei ab und starte das Skript erneut.
