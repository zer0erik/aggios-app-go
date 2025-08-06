# Aggios App

Sistema completo desenvolvido com backend em Go (Fiber) e frontend moderno.

## 🚀 Tecnologias

### Backend
- **Go 1.24** - Linguagem de programação
- **Fiber v2** - Framework web rápido e expressivo
- **CORS** - Middleware para Cross-Origin Resource Sharing
- **Logger** - Middleware para logs de requisições

### DevOps
- **Docker** - Containerização
- **Docker Compose** - Orquestração de containers
- **Air** - Hot reload para desenvolvimento
- **Makefile** - Automação de tarefas

## 📁 Estrutura do Projeto

```
aggios/
├── backend/              # API Backend em Go com Fiber
│   ├── main.go          # Arquivo principal do servidor
│   ├── go.mod           # Dependências do Go
│   └── .air.toml        # Configuração do Air (hot reload)
├── Dockerfile           # Docker para produção
├── Dockerfile.dev       # Docker para desenvolvimento
├── docker-compose.yml   # Compose para produção
├── docker-compose.dev.yml # Compose para desenvolvimento
├── Makefile             # Comandos automatizados
└── README.md            # Este arquivo
```

## 🛠️ Como Executar

### Desenvolvimento Local

1. **Clone o repositório:**
   ```bash
   git clone http://gitlab.stackbyte.cloud/zeroerik/aggios-app.git
   cd aggios
   ```

2. **Instale as dependências:**
   ```bash
   make install
   ```

3. **Execute em modo desenvolvimento:**
   ```bash
   make dev
   ```

### Com Docker (Desenvolvimento)

```bash
# Inicia o ambiente de desenvolvimento com hot reload
make docker-dev

# Para ver os logs
make docker-logs

# Para parar
make docker-stop
```

### Com Docker (Produção)

```bash
# Constrói a imagem
make docker-build

# Inicia em produção
make docker-run
```

## 📝 Comandos Disponíveis

Use `make help` para ver todos os comandos disponíveis:

- `make build` - Compila a aplicação
- `make run` - Executa localmente
- `make dev` - Desenvolvimento com hot reload
- `make test` - Executa testes
- `make docker-build` - Constrói imagem Docker
- `make docker-dev` - Desenvolvimento com Docker
- `make docker-run` - Produção com Docker

## 🌐 Endpoints

O backend estará disponível em `http://localhost:3000`

### Endpoints Disponíveis

- `GET /` - Mensagem de boas-vindas
- `GET /api/health` - Verificação de saúde do servidor

## 🐳 Deploy

### Dokploy

1. **Repository URL:** `http://gitlab.stackbyte.cloud/zeroerik/aggios-app.git`
2. **Branch:** `dev` (desenvolvimento) ou `main` (produção)
3. **Build Type:** Docker
4. **Port:** 3000

## 🔧 Desenvolvimento

### Hot Reload

O projeto usa Air para hot reload em desenvolvimento. As alterações no código são automaticamente recarregadas.

### Estrutura de Branches

- `main` - Branch de produção
- `dev` - Branch de desenvolvimento

## 📄 Licença

[Definir licença do projeto]
