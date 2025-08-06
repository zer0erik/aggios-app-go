package main

import (
	"log"

	"github.com/gofiber/fiber/v2"
	"github.com/gofiber/fiber/v2/middleware/cors"
	"github.com/gofiber/fiber/v2/middleware/logger"
)

func main() {
	// Criar uma nova instância do Fiber
	app := fiber.New()

	// Middleware
	app.Use(logger.New())
	app.Use(cors.New())

	// Rota básica
	app.Get("/", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"message": "Bem-vindo ao backend Aggios!",
			"status":  "success",
		})
	})

	// Rota de API exemplo
	app.Get("/api/health", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"status":  "ok",
			"message": "Servidor funcionando corretamente",
		})
	})

	// Iniciar o servidor na porta 3000
	log.Fatal(app.Listen(":3000"))
}
