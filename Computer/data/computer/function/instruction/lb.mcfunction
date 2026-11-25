#!jvmtimer end _dispatcher
# Input:  computer:cpu _mem_addr
# Output: computer:alu result
# static int lb(Memory mem, int addr) { return SafeAdderInt.signExtend8(mem.readByte(addr)); }

##!function computer:memory/read_byte
##!data modify storage computer:alu b set value 24
##!execute store result storage computer:alu result int 1 run compute-java shl computer:alu result computer:alu b
##!execute store result storage computer:alu result int 1 run compute-java shr_s computer:alu result computer:alu b
##!return 0

function computer:debug/print_log {"message": {"text": "Running lb", "color":"gold"}}

function computer:memory/read_byte
data modify storage computer:alu a set from storage computer:alu result
function computer:alu/int/sign_extend_8

