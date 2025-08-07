BINARY_NAME=web-app

.PHONY: build run dev watch-templ watch-go clean setup

# Setup delle dipendenze di sviluppo
setup:
	@echo "Installing development dependencies..."
	go install github.com/a-h/templ/cmd/templ@latest
	go install github.com/air-verse/air@latest
	@echo "✅ Setup complete! Run 'make dev' to start development server"

# Build dell'applicazione
build:
	$(HOME)/go/bin/templ generate
	go build -o bin/$(BINARY_NAME) cmd/web/

# Run singolo
run: build
	./bin/$(BINARY_NAME)

# Development con air
dev:
	$(HOME)/go/bin/air

# Watch separato per templ (da usare in un terminale separato)
watch-templ:
	$(HOME)/go/bin/templ generate --watch

# Watch separato per go (da usare in un terminale separato)  
watch-go:
	go run .

# Pulisci i file generati
clean:
	rm -f bin/$(BINARY_NAME)
	rm -rf tmp/

# Genera tutti i template
generate:
	$(HOME)/go/bin/templ generate
