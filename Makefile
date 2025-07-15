## help: Show this help message
.PHONY: help
help:
	@echo "OpenManus Development Commands:"
	@echo ""
	@sed -n 's/^## \(.*\): \(.*\)/  \1\t\2/p' $(MAKEFILE_LIST) | column -t -s$$'\t'

## install: Install all dependencies and setup the project
.PHONY: install
install:
	@echo "Installing OpenManus dependencies..."
	@echo "Checking for required tools..."
	@which uv || (echo "uv is required. Install with: curl -LsSf https://astral.sh/uv/install.sh | sh" && exit 1)
	@which direnv || (echo "direnv recommended. Install with: brew install direnv" && exit 0)
	@echo "Installing Python dependencies with uv..."
	uv sync
	@echo "Setting up configuration..."
	@if [ ! -f config/config.toml ]; then \
		echo "Creating config file from template..."; \
		cp config/config.example.toml config/config.toml; \
		echo ""; \
		echo "⚠️  IMPORTANT: Edit config/config.toml with your API keys"; \
		echo "   Required API keys: OPENAI_API_KEY, ANTHROPIC_API_KEY"; \
		echo "   Optional: Use 1Password CLI with direnv for secure key management"; \
		echo "   Example: export OPENAI_API_KEY=\$$(op item get 'OpenAI API Key' --fields password)"; \
		echo ""; \
	fi
	@echo "Installing Playwright browsers..."
	uv run playwright install
	@echo ""
	@echo "✅ Installation complete!"
	@echo "Next steps:"
	@echo "  1. Edit config/config.toml with your API keys"
	@echo "  2. Run 'make dev' to start development"
	@echo "  3. Run 'make run' to test the installation"

## dev: Start development environment
.PHONY: dev
dev:
	@echo "Starting OpenManus development environment..."
	@echo "Available entry points:"
	@echo "  - Single agent: make run-agent"
	@echo "  - MCP server: make run-mcp"
	@echo "  - Flow system: make run-flow"
	@echo "  - Interactive: make run-interactive"

## run: Run OpenManus in interactive mode
.PHONY: run
run:
	@echo "Running OpenManus in interactive mode..."
	uv run python main.py

## run-agent: Run single agent with custom prompt
.PHONY: run-agent
run-agent:
	@echo "Running OpenManus agent..."
	@read -p "Enter your prompt: " prompt; \
	uv run python main.py --prompt "$$prompt"

## run-mcp: Run MCP server integration
.PHONY: run-mcp
run-mcp:
	@echo "Running OpenManus MCP server..."
	uv run python run_mcp.py

## run-flow: Run multi-agent flow system
.PHONY: run-flow
run-flow:
	@echo "Running OpenManus flow system..."
	uv run python run_flow.py

## run-interactive: Run in interactive mode
.PHONY: run-interactive
run-interactive: run

## test: Run all tests
.PHONY: test
test:
	@echo "Running OpenManus tests..."
	uv run pytest

## test-verbose: Run tests with verbose output
.PHONY: test-verbose
test-verbose:
	@echo "Running OpenManus tests with verbose output..."
	uv run pytest -v

## lint: Run code linting
.PHONY: lint
lint:
	@echo "Running code linting..."
	uv run ruff check .
	uv run ruff format --check .

## format: Format code
.PHONY: format
format:
	@echo "Formatting code..."
	uv run ruff format .

## clean: Clean temporary files and caches
.PHONY: clean
clean:
	@echo "Cleaning temporary files..."
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	find . -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null || true
	find . -name ".ruff_cache" -exec rm -rf {} + 2>/dev/null || true
	@echo "Clean complete!"

## build: Build the project (Docker)
.PHONY: build
build:
	@echo "Building OpenManus Docker image..."
	docker build -t openmanus .

## docker-run: Run OpenManus in Docker
.PHONY: docker-run
docker-run: build
	@echo "Running OpenManus in Docker..."
	docker run -it --rm openmanus

## setup-env: Setup environment variables template
.PHONY: setup-env
setup-env:
	@echo "Setting up environment variables..."
	@if [ ! -f .env ]; then \
		echo "Creating .env template..."; \
		echo "# OpenManus Environment Variables" > .env; \
		echo "# Copy this file and fill in your values" >> .env; \
		echo "" >> .env; \
		echo "# Required API Keys" >> .env; \
		echo "OPENAI_API_KEY=your_openai_api_key_here" >> .env; \
		echo "ANTHROPIC_API_KEY=your_anthropic_api_key_here" >> .env; \
		echo "" >> .env; \
		echo "# Optional Configuration" >> .env; \
		echo "# AZURE_OPENAI_API_KEY=your_azure_api_key_here" >> .env; \
		echo "# AWS_ACCESS_KEY_ID=your_aws_access_key_here" >> .env; \
		echo "# AWS_SECRET_ACCESS_KEY=your_aws_secret_key_here" >> .env; \
		echo "" >> .env; \
		echo "⚠️  .env file created. Please edit it with your API keys."; \
		echo "   For security, consider using 1Password CLI with direnv instead."; \
	else \
		echo ".env file already exists"; \
	fi

## check-deps: Check if all dependencies are installed
.PHONY: check-deps
check-deps:
	@echo "Checking dependencies..."
	@which uv || (echo "❌ uv not found. Install with: curl -LsSf https://astral.sh/uv/install.sh | sh" && exit 1)
	@which python3 || (echo "❌ python3 not found" && exit 1)
	@echo "✅ All dependencies found"

## info: Show project information
.PHONY: info
info:
	@echo "OpenManus Project Information"
	@echo "============================="
	@echo "Project: OpenManus AI Agent Framework"
	@echo "Description: Open-source alternative to proprietary Manus AI"
	@echo "Python Version: $(shell python3 --version)"
	@echo "uv Version: $(shell uv --version)"
	@echo ""
	@echo "Entry Points:"
	@echo "  - main.py: Single agent mode"
	@echo "  - run_mcp.py: MCP server integration"
	@echo "  - run_flow.py: Multi-agent flow system"
	@echo ""
	@echo "Configuration: config/config.toml"
	@echo "Documentation: PROMPT.md"
	@echo "Context: TNE-CONTEXT/"
