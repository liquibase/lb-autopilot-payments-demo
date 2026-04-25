.PHONY: up claude reset demo

up:
	docker compose up -d

claude: up
	claude --dangerously-skip-permissions

reset:
	docker compose down -v
	docker compose up -d

demo: claude
