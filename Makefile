.DEFAULT_GOAL := help
.PHONY: help

help: ## Show available targets
	@echo "Available targets:"
	@grep -hE '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) | sed -E 's/:.*## /  -  /'
