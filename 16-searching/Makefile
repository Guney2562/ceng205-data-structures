# =====================================================================
# CENG 205 - konu klasörü Makefile şablonu
# Bu klasördeki, examples/ ve exercises/ altındaki HER .c dosyası
# ayrı bir program olarak build/ klasörüne derlenir.
#
#   make                          -> hepsini derle
#   make run P=examples/swap      -> derle ve çalıştır
#   make valgrind P=examples/swap -> valgrind ile bellek kontrolü
#   make list                     -> derlenebilecek programları listele
#   make clean                    -> build/ klasörünü sil
# =====================================================================

CC     := gcc
CFLAGS := -std=c11 -Wall -Wextra -Wpedantic -g -O0
LDLIBS := -lm
BUILD  := build

SRCS := $(wildcard *.c examples/*.c exercises/*.c)
BINS := $(patsubst %.c,$(BUILD)/%,$(SRCS))

# P=examples/swap.c yazılırsa sondaki .c atılır
override P := $(basename $(P))

ifneq ($(filter run valgrind,$(MAKECMDGOALS)),)
ifeq ($(strip $(P)),)
$(error Program adını ver. Örnek: make run P=examples/swap)
endif
endif

.PHONY: all run valgrind list clean

all: $(BINS)

$(BUILD)/%: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $< -o $@ $(LDLIBS)

run: $(BUILD)/$(P)
	./$(BUILD)/$(P)

valgrind: $(BUILD)/$(P)
	valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes ./$(BUILD)/$(P)

list:
	@for f in $(SRCS); do echo "  $${f%.c}"; done

clean:
	rm -rf $(BUILD)
