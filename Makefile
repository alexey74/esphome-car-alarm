SHELL := /bin/bash

PRJ ?= $(shell basename $$PWD)
DEV ?= /dev/ttyUSB0

-include .env
export

all: e-run
logs: e-logs

loop:
	until $(MAKE) e-run ; do sleep 1 ; done

e-run: A=--device $(DEV) # --upload_speed 115200
e-logs: A=--device $(DEV)

e-%:
	$(MAKE) dc-run A='--remove-orphans -- esphome -s name $(PRJ) $* $(PRJ).yml $(A)'

dc-%:
	docker compose $* $(A)
