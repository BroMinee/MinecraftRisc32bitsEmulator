#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int mul(int rs1, int rs2) { return SafeAdderInt.mul(rs1, rs2); }

##!execute store result storage computer:alu result int 1 run compute-java mul computer:cpu rs1_val computer:cpu rs2_val
##!return 0

function computer:debug/print_log {"message": {"text": "Running mul", "color":"gold"}}

execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer computer:alu/mul_fast
execute if score _ok alu matches 1 run return 0

data modify storage computer:alu a set from storage computer:cpu rs1_val
data modify storage computer:alu b set from storage computer:cpu rs2_val
function computer:alu/int/mul

