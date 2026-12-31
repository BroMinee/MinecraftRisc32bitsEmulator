#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int xor(int rs1, int rs2) { return SafeAdderInt.xor(rs1, rs2); }

##!execute store result storage computer:alu result int 1 run compute-java xor computer:cpu rs1_val computer:cpu rs2_val
##!return 0

function computer:debug/print_log {"message": {"text": "Running xor", "color":"gold"}}

data modify storage computer:alu result set compute default integer computer:alu/xor_regs

