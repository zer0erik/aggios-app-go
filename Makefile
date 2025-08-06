# Makefile para o projeto Aggios

.PHONY: help build run dev stop clean test docker-build docker-run docker-dev

# Variáveis
BINARY_NAME=aggios-backend
DOCKER_IMAGE=aggios-app
BACKEND_DIR=./backend

help: ## Mostra esta ajuda
	@echo "Comandos disponíveis:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

build: ## Compila a aplicação Go
	@echo "Compilando aplicação..."
	cd $(BACKEND_DIR) && go build -o $(BINARY_NAME) .

run: ## Executa a aplicação localmente
	@echo "Executando aplicação..."
	cd $(BACKEND_DIR) && go run .

dev: ## Executa em modo desenvolvimento com hot reload
	@echo "Iniciando desenvolvimento..."
	cd $(BACKEND_DIR) && air

test: ## Executa os testes
	@echo "Executando testes..."
	cd $(BACKEND_DIR) && go test ./...

clean: ## Remove arquivos compilados
	@echo "Limpando arquivos..."
	cd $(BACKEND_DIR) && rm -f $(BINARY_NAME)
	cd $(BACKEND_DIR) && rm -rf tmp/

docker-build: ## Constrói a imagem Docker
	@echo "Construindo imagem Docker..."
	docker build -t $(DOCKER_IMAGE) .

docker-run: ## Executa com Docker Compose (produção)
	@echo "Iniciando com Docker Compose..."
	docker-compose up -d

docker-dev: ## Executa com Docker Compose (desenvolvimento)
	@echo "Iniciando desenvolvimento com Docker..."
	docker-compose -f docker-compose.dev.yml up

docker-stop: ## Para os containers
	@echo "Parando containers..."
	docker-compose down
	docker-compose -f docker-compose.dev.yml down

docker-logs: ## Mostra logs dos containers
	docker-compose logs -f

install: ## Instala dependências
	@echo "Instalando dependências..."
	cd $(BACKEND_DIR) && go mod tidy
	cd $(BACKEND_DIR) && go mod download
