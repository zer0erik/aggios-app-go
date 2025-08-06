# Multi-stage Dockerfile para o backend Go
FROM golang:1.24-alpine AS builder

# Instalar dependências necessárias
RUN apk add --no-cache git

WORKDIR /app

# Copiar go mod e sum files primeiro (para melhor cache)
COPY backend/go.mod backend/go.sum ./

# Download dependencies
RUN go mod download

# Copiar source code
COPY backend/ .

# Build da aplicação com flags otimizadas
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-w -s" -o main .

# Stage final - imagem mínima
FROM alpine:latest

# Instalar certificados SSL e timezone
RUN apk --no-cache add ca-certificates tzdata

# Criar usuário não-root para segurança
RUN addgroup -g 1001 -S appgroup && \
    adduser -u 1001 -S appuser -G appgroup

WORKDIR /app

# Copiar o binário do stage builder
COPY --from=builder /app/main .

# Mudar ownership para o usuário não-root
RUN chown -R appuser:appgroup /app

# Mudar para usuário não-root
USER appuser

# Expor a porta
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:3000/api/health || exit 1

# Comando para executar
CMD ["./main"]
