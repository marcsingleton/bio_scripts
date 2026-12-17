SCRIPTS_DIR := scripts
BUILD_DIR := build
INSTALL_DIR := $(HOME)/.local/bin

DEFAULT_INTERPRETER := /usr/bin/env bash
TARGET_INTERPRETER := /usr/bin/env bash

SCRIPTS_PATHS := $(wildcard $(SCRIPTS_DIR)/*.sh)
BUILD_TARGETS := $(patsubst $(SCRIPTS_DIR)/%.sh, $(BUILD_DIR)/%.sh, $(SCRIPTS_PATHS))
INSTALL_TARGETS := $(patsubst $(SCRIPTS_DIR)/%.sh, $(INSTALL_DIR)/%.sh, $(SCRIPTS_PATHS))

.PHONY: all build clean install uninstall

all: $(BUILD_TARGETS)

clean:
	rm -rf $(BUILD_DIR)

install: $(BUILD_TARGETS)
	mkdir -p "$(INSTALL_DIR)"
	install $^ "$(INSTALL_DIR)"

uninstall:
	rm -f $(INSTALL_TARGETS)

$(BUILD_DIR):
	mkdir -p $@

$(BUILD_DIR)/%.sh: $(SCRIPTS_DIR)/%.sh | $(BUILD_DIR)
	sed '1s|^#!$(DEFAULT_INTERPRETER)|#!$(TARGET_INTERPRETER)|' $^ > $@
