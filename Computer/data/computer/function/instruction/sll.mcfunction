#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int sll(int rs1, int rs2) { return SafeAdderInt.shl(rs1, SafeAdderInt.maskLowBits(rs2, 5)); }

##!execute store result storage computer:alu result int 1 run compute-java shl computer:cpu rs1_val computer:cpu rs2_val
##!return 0

function computer:debug/print_log {"message": {"text": "Running sll", "color":"gold"}}

execute store result score _shamt alu run compute default integer computer:alu/shamt_rs2
execute if score _shamt alu matches 0 run return run data modify storage computer:alu result set from storage computer:cpu rs1_val
execute if score _shamt alu matches 31 run return run data modify storage computer:alu result set compute default integer computer:alu/sll31
data modify storage computer:alu result set compute default integer computer:alu/sll_var

