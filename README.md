# Aggios

Sistema completo desenvolvido com backend em Go (Fiber) e frontend moderno.

## Estrutura do Projeto

```
aggios/
├── backend/          # API Backend em Go com Fiber
│   ├── main.go       # Arquivo principal do servidor
│   ├── go.mod        # Dependências do Go
│   └── README.md     # Documentação do backend
└── README.md         # Este arquivo
```

## Tecnologias Utilizadas

### Backend
- **Go** - Linguagem de programação
- **Fiber** - Framework web rápido e expressivo
- **CORS** - Middleware para Cross-Origin Resource Sharing
- **Logger** - Middleware para logs de requisições

## Como Executar

### Backend

1. Navegue até a pasta backend:
   ```bash
   cd backend
   ```

2. Instale as dependências:
   ```bash
   go mod tidy
   ```

3. Execute o servidor:
   ```bash
   go run main.go
   ```

O backend estará disponível em `http://localhost:3000`

### Endpoints Disponíveis

- `GET /` - Mensagem de boas-vindas
- `GET /api/health` - Verificação de saúde do servidor

## Desenvolvimento

Este projeto está em desenvolvimento ativo. Contribuições são bem-vindas!

## Licença

[Definir licença do projeto]
