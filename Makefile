.DEFAULT_GOAL := help

.PHONY: help
help: ## Show this help
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z0-9_-]+:.*?## / \
		{printf "\033[38;2;98;209;150m%-15s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

export
NOW = $(shell date '+%Y%m%d-%H%M%S')

#######################################################################################################################
# rustfs
#######################################################################################################################
IMAGE_NAME = rustfs/rustfs
IMAGE_TAG = latest


.PHONY: setup
setup: ## setup
	mkdir -p data logs
	sudo chown -R 10001:10001 data logs

.PHONY: clean
clean: ## clean
	sudo rm -rf data logs

up-rustfs: ## Start rustfs.
	docker run -d --name rustfs -p 19000:9000 -p 19001:9001 \
		--shm-size=2g \
		-e RUSTFS_ACCESS_KEY=imo \
		-e RUSTFS_SECRET_KEY=kuri \
		-v $(shell pwd)/data:/data \
		-v $(shell pwd)/logs:/logs \
		$(IMAGE_NAME):$(IMAGE_TAG)

# Open your web browser and navigate to http://localhost:9001 to access the RustFS console.
# Default credentials: rustfsadmin / rustfsadmin

down-rustfs: ## Stop rustfs.
	docker stop rustfs || :
	docker rm rustfs || :

ps-rustfs: ## Status rustfs.
	docker ps -a -f name=rustfs || :

log-rustfs: ## Log rustfs.
	docker logs -f rustfs || :



