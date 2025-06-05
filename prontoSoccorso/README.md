# Pronto Soccorso - Gestione Clinica

Questa applicazione Django gestisce un sistema informatizzato per un pronto soccorso, comprendente pazienti, visite, triage, diagnosi, dimissioni, farmaci, somministrazioni, prescrizioni ed esami.

## Requisiti

- Python 3.8+
- MySQL server
- Django 3.2+
- Librerie Python richieste (`pip install -r requirements.txt`)

## Configurazione iniziale

### 1. Creazione del database MySQL
```
python3 crea_database.py
```

### 2. Popolamento del database con dati di esempio
```
python3 dbPopulation/populate.py
```

## Migrazioni e avvio del server

#### Eseguire le migrazioni per creare le tabelle nel database
```
python3 manage.py makemigrations
python3 manage.py migrate
```

### Avviare il server di sviluppo Django
```
python3 manage.py runserver
```

## Navigazione e funzionalità
- Pagina principale: pulsanti di accesso rapido a tutte le sezioni principali.

- Lista Pazienti: elenco di tutti i pazienti registrati.

- Dettaglio Cartella Clinica Paziente: visualizza visite, triage, diagnosi, procedure terapeutiche e somministrazioni relative a un paziente.

- Lista Medici: elenco di tutti i medici con le loro specializzazioni.

- Pazienti in Pronto Soccorso per Codice Gravità: riepilogo del numero di pazienti attualmente in attesa, suddivisi per codice colore (bianco, verde, giallo, rosso).

- Struttura Farmaci: visualizza farmaci, formati, confezioni e unità fisiche con stato di disponibilità.

## Comandi utili

- Svuotare il db:
    ```
    python3 dbPopulation/svuota_db.py
    ```

- Creare superuser admin (per accedere all'admin Django)
    ```
    python3 manage.py createsuperuser
    ```

- Recuperare password admin (se dimenticata)
    - Modificare la password con:
        ```
        python3 manage.py changepassword <nome_utente>
        ```

## Note
- I file multimediali (es. referti) sono salvati nella cartella **/media**.
- L'app utilizza Bootstrap per il frontend, garantendo un'interfaccia responsive.