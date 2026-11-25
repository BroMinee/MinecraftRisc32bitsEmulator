#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu imm
# Output: computer:alu result
# static int xori(int rs1, int imm) { return SafeAdderInt.xor(rs1, imm); }

##!execute store result storage computer:alu result int 1 run compute-java xor computer:cpu rs1_val computer:cpu imm
##!return 0

function computer:debug/print_log {"message": {"text": "Running xori", "color":"gold"}}

data modify storage computer:alu a set from storage computer:cpu rs1_val
data modify storage computer:alu b set from storage computer:cpu imm
function computer:alu/int/xor

