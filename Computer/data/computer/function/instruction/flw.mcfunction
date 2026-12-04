#!jvmtimer end _dispatcher
# Input:  computer:cpu _mem_addr
# Output: computer:alu result (float)
# f[rd] = Float.intBitsToFloat(mem.readWord(addr))

##!function computer:memory/read_word
##!compute-java int_bits_to_float computer:alu result computer:alu result
##!return 0

function computer:debug/print_log {"message": {"text": "Running flw", "color":"gold"}}

# read with float cache (fast path) or fallback to int_bits_to_float
function computer:memory/read_word_float

