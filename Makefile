COMPOSE = podman-compose
BUILD_ARGS = --podman-build-args="--network=host"

.PHONY: up down build update logs

up:
	$(COMPOSE) $(BUILD_ARGS) up -d

down:
	$(COMPOSE) down

build:
	$(COMPOSE) $(BUILD_ARGS) build

update:
	$(COMPOSE) $(BUILD_ARGS) build --no-cache
	$(COMPOSE) $(BUILD_ARGS) up -d --force-recreate

logs:
	$(COMPOSE) logs -f

firmware:
	mkdir -p firmware
	docker run --rm -it \
		--entrypoint /bin/bash \
		-v "$(PWD)/firmware:/out" \
		starfiveklipper-klipper -c " \
			apt-get update && apt-get install -y --no-install-recommends gcc-arm-none-eabi libnewlib-arm-none-eabi libncurses-dev && \
			cd /opt/klipper && \
			make menuconfig && \
			make -j\$$(nproc) && \
			cp out/klipper.uf2 /out/klipper.uf2 \
		"
