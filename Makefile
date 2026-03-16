.PHONY: dev stop enter-ollama

dev:
	@echo "Stopping any existing containers..."
	-docker stop open-webui ollama 2>/dev/null
	-docker rm open-webui ollama 2>/dev/null
	@echo "Starting ollama..."
	docker run -d \
	--name ollama \
	-p 11434:11434 \
	-v ollama:/root/.ollama \
	ollama/ollama
	@echo "Starting open-webui..."
	docker run -d -p 3000:8080 \
	--name open-webui \
	-e OLLAMA_BASE_URL=http://ollama:11434 \
	--link ollama \
	ghcr.io/open-webui/open-webui:main
	@echo "Done! OpenWebUI: http://localhost:3000"

stop:
	docker stop open-webui ollama
	docker rm open-webui ollama

enter-ollama:
	docker exec -it ollama bash
