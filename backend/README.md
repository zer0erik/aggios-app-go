# Backend Aggios

Backend desenvolvido em Go utilizando o framework Fiber.

## Pré-requisitos

- Go 1.19 ou superior

## Instalação

1. Clone o repositório
2. Navegue até a pasta backend
3. Instale as dependências:
   ```bash
   go mod tidy
   ```

## Executar o projeto

```bash
go run main.go
```

O servidor estará disponível em `http://localhost:3000`

## Endpoints disponíveis

- `GET /` - Mensagem de boas-vindas
- `GET /api/health` - Verificação de saúde do servidor

## Estrutura do projeto

```
backend/
├── main.go          # Arquivo principal
├── go.mod           # Dependências do módulo
├── go.sum           # Checksums das dependências
├── .gitignore       # Arquivos ignorados pelo Git
└── README.md        # Este arquivo
```
