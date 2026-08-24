up:
	docker compose up -d

down:
	docker compose down

logs:
	docker compose logs -f postgres

psql:
	docker exec -it postgres-performance-lab psql -U postgres -d ecommerce

reset:
	docker compose down -v
	docker compose up -d

backup:
	./scripts/backup.sh

restore:
	./scripts/restore.sh
