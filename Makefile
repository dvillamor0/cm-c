COMPOSE = podman-compose

.PHONY: up down build update logs firmware

# Levanta todos los contenedores en segundo plano
up:
	$(COMPOSE) up -d

# Detiene y elimina los contenedores (conservando volúmenes y config)
down:
	$(COMPOSE) down

# Construye las imágenes en riscv64
build:
	$(COMPOSE) build

# Reconstruye desde cero sin caché (descarga últimas versiones de Klipper/Moonraker/Mainsail) y levanta
update:
	$(COMPOSE) build --no-cache
	$(COMPOSE) up -d --force-recreate

# Muestra los logs en tiempo real de todos los servicios
logs:
	$(COMPOSE) logs -f

# Compila klipper.uf2 para la Raspberry Pi Pico y lo guarda en ./firmware/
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

