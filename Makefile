BINARY_NAME=web-app

# Detect OS for cross-platform compatibility
ifeq ($(OS),Windows_NT)
    # Windows
    RM = del /Q
    RMDIR = rmdir /S /Q
    MKDIR = mkdir
    BINARY_EXT = .exe
else
    # Unix-like (Linux, macOS)
    RM = rm -f
    RMDIR = rm -rf
    MKDIR = mkdir -p
    BINARY_EXT =
endif

.PHONY: build run dev watch-templ watch-go clean setup

# Setup delle dipendenze di sviluppo
setup:
	@echo "Installing development dependencies..."
	go mod tidy
	go install github.com/a-h/templ/cmd/templ@latest
	go install github.com/air-verse/air@latest
	@echo "✅ Setup complete! Run 'make dev' to start development server"

# Build dell'applicazione
build:
	templ generate
	go build -o bin/$(BINARY_NAME)$(BINARY_EXT) cmd/web/

# Run singolo
run: build
	./bin/$(BINARY_NAME)$(BINARY_EXT)

# Development con air
dev:
	air

# Watch separato per templ (da usare in un terminale separato)
watch-templ:
	templ generate --watch

# Watch separato per go (da usare in un terminale separato)  
watch-go:
	go run .

# Pulisci i file generati
clean:
ifeq ($(OS),Windows_NT)
	if exist bin\$(BINARY_NAME)$(BINARY_EXT) $(RM) bin\$(BINARY_NAME)$(BINARY_EXT)
	if exist tmp $(RMDIR) tmp
else
	$(RM) bin/$(BINARY_NAME)$(BINARY_EXT)
	$(RMDIR) tmp/
endif

# Genera tutti i template
generate:
	templ generate
