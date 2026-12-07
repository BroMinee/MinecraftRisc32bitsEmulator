#!jvmtimer end _dispatcher
# Input:  computer:cpu _mem_addr, computer:cpu rs2_val (float)
# Output: None
# Update: RAM at _mem_addr
# mem.writeWord(addr, Float.floatToRawIntBits(f[rs2]))
# Skip float_to_raw_int_bits on the hot path. Only float_value is stored.
# A later int-read of this cell rebuilds the int bits via materialize_int.

##!execute store result storage computer:alu result int 1 run compute-java float_to_raw_int_bits computer:cpu rs2_val
##!data modify storage computer:alu a set from storage computer:alu result
##!function computer:memory/write_word
##!return 0

function computer:debug/print_log {"message": {"text": "Running fsw", "color":"gold"}}

data modify storage computer:cpu _mem_float_val set from storage computer:cpu rs2_val
function computer:memory/write_word_float
