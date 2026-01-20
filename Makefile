.PHONY: install-frontend start-frontend build-frontend install-backend start-backend run-all

install-frontend:
	cd src && npm install

start-frontend:
	cd src && npm run serve

build-frontend:
	cd src && npm run build

install-backend:
	python3 -m venv .venv && . .venv/bin/activate && pip install --upgrade pip && pip install -r backend/requirements.txt

start-backend:
	. .venv/bin/activate && uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000

run-all:
	@echo "Start backend in background and frontend in foreground"
	. .venv/bin/activate && (uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000 &) && cd src && npm run serve

help:
	@echo "Comandos disponíveis:"
	@echo
	@echo "  install-frontend   Instala dependências do frontend (npm install em src)"
	@echo "  start-frontend     Inicia frontend (npm run serve em src)"
	@echo "  build-frontend     Compila o frontend (npm run build em src)"
	@echo "  install-backend    Cria venv e instala dependências do backend"
	@echo "  start-backend      Inicia backend (uvicorn) com venv ativado"
	@echo "  run-all            Inicia backend em background e frontend em foreground"