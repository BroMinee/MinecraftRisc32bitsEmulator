#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int mul(int rs1, int rs2) { return SafeAdderInt.mul(rs1, rs2); }

##!execute store result storage computer:alu result int 1 run compute-java mul computer:cpu rs1_val computer:cpu rs2_val
##!return 0

function computer:debug/print_log {"message": {"text": "Running mul", "color":"gold"}}

execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer computer:alu/mul_fast
execute if score _ok alu matches 1 run return 0

execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer computer:alu/mul_wrap_try
execute if score _ok alu matches 1 run return 0

execute store result score _cs alu run compute default integer computer:alu/mul_wrap_cs
execute if score _cs alu matches 0.. run return run data modify storage computer:alu result set compute default integer computer:alu/mul_wrap_pos
data modify storage computer:alu result set compute default integer computer:alu/mul_wrap_neg

