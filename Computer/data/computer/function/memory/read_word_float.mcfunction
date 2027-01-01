# public float readWordFloat(int addr)
# Input:  computer:cpu _mem_addr
# Output: computer:alu result (float)
# Fast path: read float_value cache if present (written by FSW)
# Fallback: read int bits and convert via int_bits_to_float

scoreboard players add read stats 1

# MMIO: random (0x0FFE0200 = 268304896) — no float cache for MMIO
execute if data storage computer:cpu {_mem_addr: 268304896} run function computer:cycle/random/generate
execute if data storage computer:cpu {_mem_addr: 268304896} run data modify storage computer:alu a set from storage computer:alu result
execute if data storage computer:cpu {_mem_addr: 268304896} run return run function computer:alu/float/int_bits_to_float

# MMIO: cycle counter (0x0FFE0300 = 268305152) — no float cache for MMIO
execute if data storage computer:cpu {_mem_addr: 268305152} run execute store result storage computer:alu result int 1 run scoreboard players get cycle stats
execute if data storage computer:cpu {_mem_addr: 268305152} run data modify storage computer:alu a set from storage computer:alu result
execute if data storage computer:cpu {_mem_addr: 268305152} run return run function computer:alu/float/int_bits_to_float

# MMIO: real time of day in seconds (0x0FFE0304 = 268305156) — no float cache for MMIO
execute if data storage computer:cpu {_mem_addr: 268305156} run function computer:cycle/time/read_seconds
execute if data storage computer:cpu {_mem_addr: 268305156} run data modify storage computer:alu a set from storage computer:alu result
execute if data storage computer:cpu {_mem_addr: 268305156} run return run function computer:alu/float/int_bits_to_float

# Compute word-aligned address and read int bits into _mem_word
function computer:memory/__internal/compute_addr

# Fast path: float_value cache present (written by FSW)
function computer:memory/__internal/read_word_float with storage computer:cpu
