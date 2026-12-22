CC      = riscv32-unknown-linux-gnu-gcc
LD      = riscv32-unknown-linux-gnu-ld
OBJCOPY = riscv32-unknown-linux-gnu-objcopy
OBJDUMP = riscv32-unknown-linux-gnu-objdump
AR      = riscv32-unknown-linux-gnu-ar

# Usage: make PROG=<name>
# Builds every .c / .s of Computer/data/computer/function/program/<name>/ with the SDK lib.
# Build artifacts are written next to the sources (ignored by git).
SDK_DIR     := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
PROGRAM_DIR := $(SDK_DIR)/../Computer/data/computer/function/program

ifndef PROG
$(error PROG is not set: make PROG=<name> (one of: $(notdir $(wildcard $(PROGRAM_DIR)/*))))
endif

SRC_DIR  := $(PROGRAM_DIR)/$(PROG)
SRCS     := $(wildcard $(SRC_DIR)/*.c) $(wildcard $(SRC_DIR)/*.s)
ifeq ($(SRCS),)
$(error No .c or .s source in $(SRC_DIR))
endif

CFLAGS   = -march=rv32imf -mabi=ilp32f -O3 -ffreestanding -nostdlib -I$(SDK_DIR)

# Program objects first: its code starts at address 0 (see linker.ld)
PROG_OBJS := $(patsubst %.s,%.o,$(patsubst %.c,%.o,$(SRCS)))
LIB_OBJS  := $(patsubst %.c,%.o,$(wildcard $(SDK_DIR)/lib/*.c))
# Static archive: only the lib functions the program does not define itself are linked
LIB       := $(SDK_DIR)/lib/libsdk.a

ELF  := $(SRC_DIR)/program.elf
BIN  := $(SRC_DIR)/program.bin
LST  := $(SRC_DIR)/program.lst
DUMP := $(SRC_DIR)/output_dump.txt

.PHONY: all clean

all: $(DUMP) $(LST)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

%.o: %.s
	$(CC) $(CFLAGS) -c $< -o $@

$(LIB): $(LIB_OBJS)
	$(AR) rcs $@ $^

$(ELF): $(PROG_OBJS) $(LIB)
	$(LD) -T $(SDK_DIR)/linker.ld -o $@ $(PROG_OBJS) $(LIB)

$(LST): $(ELF)
	$(OBJDUMP) -d $< > $@

$(BIN): $(ELF)
	$(OBJCOPY) -O binary $< $@

$(DUMP): $(BIN)
	hexdump -v -C $< > $@
	@echo "Build complete: $(PROG) ($$(wc -c < $<) bytes)"

clean:
	rm -f $(PROG_OBJS) $(LIB_OBJS) $(LIB) $(ELF) $(BIN) $(LST) $(DUMP)
