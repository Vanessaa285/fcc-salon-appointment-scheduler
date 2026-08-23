#!/bin/bash

# Variable für den Datenbank-Zugriff vorbereiten
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"

echo -e "\n~~~~~ MY SALON ~~~~~\n"
echo -e "Welcome to My Salon, how can I help you?\n"

# Das Hauptmenü als Funktion, damit wir es bei Fehlern neu aufrufen können
MAIN_MENU() {
  
  # Wenn ein Argument ($1) übergeben wurde (z.B. eine Fehlermeldung), zeige es an
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  # 1. ALLE SERVICES AUSLESEN UND ANZEIGEN
  # Hole alle Services aus der Datenbank
  AVAILABLE_SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id")
  
  # Formatiere die Ausgabe als "#) <service>"
  echo "$AVAILABLE_SERVICES" | while read SERVICE_ID BAR NAME
  do
    echo "$SERVICE_ID) $NAME"
  done

  # 2. NUTZER NACH SERVICE FRAGEN
  read SERVICE_ID_SELECTED

  # Prüfen, ob die eingegebene ID in der Datenbank existiert
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")

  # Wenn der Service nicht existiert (Variable ist leer)
  if [[ -z $SERVICE_NAME ]]
  then
    # Rufe das Menü erneut auf und übergebe eine Fehlermeldung
    MAIN_MENU "I could not find that service. What would you like today?"
  else
    
    # 3. KUNDEN-TELEFONNUMMER ABFRAGEN
    echo -e "\nWhat's your phone number?"
    read CUSTOMER_PHONE

    # In der Datenbank nach der Telefonnummer suchen
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")

    # 4. NEUEN KUNDEN REGISTRIEREN (Falls nicht gefunden)
    if [[ -z $CUSTOMER_NAME ]]
    then
      echo -e "\nI don't have a record for that phone number, what's your name?"
      read CUSTOMER_NAME
      
      # Den neuen Kunden in die Datenbank einfügen
      INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
    fi

    # 5. TERMINZEIT ABFRAGEN
    # Wir formatieren den Namen direkt sauber, um Leerzeichen von Postgres zu entfernen
    SERVICE_NAME_FORMATTED=$(echo $SERVICE_NAME)
    CUSTOMER_NAME_FORMATTED=$(echo $CUSTOMER_NAME)

    echo -e "\nWhat time would you like your $SERVICE_NAME_FORMATTED, $CUSTOMER_NAME_FORMATTED?"
    read SERVICE_TIME

    # Die Kunden-ID holen (wir brauchen sie für die appointments-Tabelle)
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")

    # 6. TERMIN IN DIE DATENBANK EINTRAGEN
    INSERT_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")

    # 7. ABSCHLUSSMELDUNG AUSGEBEN
    echo -e "\nI have put you down for a $SERVICE_NAME_FORMATTED at $SERVICE_TIME, $CUSTOMER_NAME_FORMATTED."
    
  fi
}

# Hier starten wir das Programm, indem wir die Funktion das erste Mal aufrufen
MAIN_MENU















