# Go Web App

Una applicazione web Go con autenticazione e gestione utenti, usando Templ per il templating.

## Setup Sviluppo

### Prerequisiti

- Go 1.21 o superiore
- SQLite

### Installazione

```bash
# Clona il repository
git clone <repository-url>
cd go-web

# Installa le dipendenze Go
go mod tidy

# Installa le dipendenze di sviluppo (templ e air)
make setup

# Genera i template e builda l'applicazione
make build

# Avvia in modalità development (con hot reload)
make dev
```

### Comandi Disponibili

```bash
# Setup delle dipendenze di sviluppo
make setup

# Development con hot reload automatico
make dev

# Build dell'applicazione
make build

# Esegui l'applicazione
make run

# Genera solo i template Templ
make generate

# Pulisci i file generati
make clean

# Watch separato per template (se preferisci 2 terminali)
make watch-templ
```

## Struttura Progetto

```
cmd/web/           # Entry point dell'applicazione
pkg/auth/          # Autenticazione e gestione utenti
pkg/db/            # Database e modelli
pkg/utils/         # Utility varie
pkg/templates/     # Template Templ componenti
cmd/web/templates/ # Template Templ pagine
```

## Tecnologie

- **Go** - Backend
- **Templ** - Templating HTML type-safe
- **SQLite** - Database
- **Air** - Hot reload per development
- **bcrypt** - Hash delle password

## Development

Il progetto usa:

- **Templ** per generare template HTML type-safe
- **Air** per hot reload automatico durante lo sviluppo
- **Makefile** per automatizzare i task comuni

Tutte le dipendenze di sviluppo (Air, Templ) sono gestite tramite Go modules, quindi non è necessario installarle globalmente.

## Database

Il database SQLite viene creato automaticamente al primo avvio in `./database.db`. Include:

- Tabella `users` con un utente admin di default
- Tabella `sessions` per la gestione delle sessioni
