.PHONY: up down restart logs ps reset

up:         ## Start local DB stack
	./scripts/up.sh db

down:       ## Stop local DB stack (keeps volumes)
	./scripts/down.sh db

restart:    ## Restart local DB stack
	./scripts/restart.sh db

logs:       ## Tail MySQL logs
	./scripts/logs.sh mysql

ps:         ## Show running containers
	./scripts/ps.sh

reset:      ## Remove containers + volumes (DANGEROUS)
	./scripts/reset.sh db
