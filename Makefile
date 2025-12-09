rwildcard=$(wildcard $1$2) $(foreach d,$(wildcard $1*),$(call rwildcard,$d/,$2))

SOURCE_DIR := source/
OUTPUT_DIR := .build/
LIBRAR_DIR := libraries/
INCLUD_DIR := include/

SOURCES := $(call rwildcard,$(SOURCE_DIR),*.c)
OUTPUTS := $(SOURCES:$(SOURCE_DIR)%.c=$(OUTPUT_DIR)%.o)
DEPENDS := $(SOURCES:$(SOURCE_DIR)%.c=$(OUTPUT_DIR)%.dep)

LIBS := $(shell pkg-config --libs gtk+-3.0 gdk-3.0 x11) -liup -lm

CFLAGS := -std=c89 -Wall -Wextra -Wpedantic -Werror -g3 -fanalyzer -I$(INCLUD_DIR) -Os
LDFLAGS := -fuse-ld=mold -L$(LIBRAR_DIR) $(LIBS) -flto

run: build
	@$(OUTPUT_DIR)main
.PHONY: run

build: $(OUTPUT_DIR)main
.PHONY: build

$(OUTPUT_DIR)main: $(OUTPUTS)
	@echo LD $(OUTPUT_DIR)main
	@$(CC) $(CFLAGS) $(LDFLAGS) $^ -o $(OUTPUT_DIR)main

$(OUTPUT_DIR)%.o: $(SOURCE_DIR)%.c Makefile
	@echo CC $<
	@mkdir -p $(dir $@)
	@$(CC) $(CFLAGS) $< -c -o $@ -MMD -MP -MF $(OUTPUT_DIR)$*.dep

debug:
	@echo $(DEPENDS)
.PHONY: debug

-include $(DEPENDS)

