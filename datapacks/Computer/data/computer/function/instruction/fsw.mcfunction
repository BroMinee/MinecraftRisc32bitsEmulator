#!jvmtimer end _dispatcher
# Input:  computer:cpu _mem_addr, computer:cpu rs2_val (float)
# Output: None
# Update: RAM at _mem_addr
# mem.writeWord(addr, Float.floatToRawIntBits(f[rs2]))

##!execute store result storage computer:alu result int 1 run compute-java float_to_raw_int_bits computer:cpu rs2_val
##!data modify storage computer:alu a set from storage computer:alu result
##!function computer:memory/write_word
##!return 0

function computer:debug/print_log {"message": {"text": "Running fsw", "color":"gold"}}

# save float value for the cache
data modify storage computer:cpu _mem_float_val set from storage computer:cpu rs2_val

# convert float -> int bits (needed for 'value' field, used by LW)
data modify storage computer:alu a set from storage computer:cpu rs2_val
function computer:alu/float/float_to_raw_int_bits

# write int bits + float cache to memory
data modify storage computer:alu a set from storage computer:alu result
function computer:memory/write_word_float

