# Configurações do Quorum Explorer
DOCKER_COMPOSE = docker compose
CONTAINER_NAME = quorum-explorer
PORT = 25000

# Cores para output
GREEN = \033[0;32m
YELLOW = \033[1;33m
RED = \033[0;31m
NC = \033[0m # No Color

.PHONY: help start stop restart status logs clean setup dev

help:
	@echo "${GREEN}Comandos disponíveis para o Quorum Explorer:${NC}"
	@echo "  ${YELLOW}make setup${NC}    - Configura e inicia o Quorum Explorer"
	@echo "  ${YELLOW}make start${NC}    - Inicia o Quorum Explorer"
	@echo "  ${YELLOW}make stop${NC}     - Para o Quorum Explorer"
	@echo "  ${YELLOW}make restart${NC}  - Reinicia o Quorum Explorer"
	@echo "  ${YELLOW}make status${NC}   - Mostra o status do container"
	@echo "  ${YELLOW}make logs${NC}     - Mostra os logs do Quorum Explorer"
	@echo "  ${YELLOW}make clean${NC}    - Remove o container (CUIDADO!)"
	@echo "  ${YELLOW}make open${NC}     - Abre o Quorum Explorer no navegador"
	@echo "  ${YELLOW}make dev${NC}      - Executa em modo desenvolvimento local"

setup:
	@echo "${GREEN}Configurando Quorum Explorer...${NC}"
	@echo "${GREEN}Iniciando Quorum Explorer...${NC}"
	@$(DOCKER_COMPOSE) up -d
	@echo "${GREEN}Quorum Explorer configurado e iniciado!${NC}"
	@echo "${YELLOW}Acesse: http://localhost:${PORT}${NC}"
	@echo "${YELLOW}Ou pelo IP público: http://147.93.11.54:${PORT}${NC}"

start:
	@echo "${GREEN}Iniciando Quorum Explorer...${NC}"
	@$(DOCKER_COMPOSE) up -d
	@echo "${GREEN}Quorum Explorer iniciado!${NC}"
	@echo "${YELLOW}Acesse: http://localhost:${PORT}${NC}"

stop:
	@echo "${YELLOW}Parando Quorum Explorer...${NC}"
	@$(DOCKER_COMPOSE) stop
	@echo "${GREEN}Quorum Explorer parado.${NC}"

restart:
	@echo "${YELLOW}Reiniciando Quorum Explorer...${NC}"
	@$(DOCKER_COMPOSE) restart
	@echo "${GREEN}Quorum Explorer reiniciado.${NC}"

status:
	@echo "${GREEN}Status do Quorum Explorer:${NC}"
	@$(DOCKER_COMPOSE) ps

logs:
	@echo "${GREEN}Logs do Quorum Explorer (Ctrl+C para sair):${NC}"
	@$(DOCKER_COMPOSE) logs -f

clean:
	@echo "${RED}⚠️  Atenção: Isso removerá o Quorum Explorer!${NC}"
	@read -p "Tem certeza que deseja continuar? (y/n): " confirm && [ $${confirm:-n} = "y" ] || exit 1
	@echo "${YELLOW}Removendo Quorum Explorer...${NC}"
	@$(DOCKER_COMPOSE) down
	@echo "${GREEN}Limpeza concluída.${NC}"

open:
	@echo "${GREEN}Abrindo Quorum Explorer no navegador...${NC}"
	@xdg-open http://localhost:${PORT} 2>/dev/null || \
	open http://localhost:${PORT} 2>/dev/null || \
	echo "${YELLOW}Abra manualmente no seu navegador: http://localhost:${PORT}${NC}"

dev:
	@echo "${GREEN}Instalando dependências...${NC}"
	@npm install
	@echo "${GREEN}Iniciando em modo desenvolvimento...${NC}"
	@cp env.local .env.local
	@npm run dev 