#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int mulhu(int rs1, int rs2) { return SafeAdderInt.mulhu(rs1, rs2); }


##!compute-java mul_long_unsigned computer:cpu rs1_val computer:cpu rs2_val computer:alu result_long
##!execute store result storage computer:alu result int 1 run data get storage computer:alu result_long 0.000000000232830644
##!return 0

function computer:debug/print_log {"message": {"text": "Running mulhu", "color":"gold"}}

execute store result score _a alu run data get storage computer:cpu rs1_val
execute store result score _b alu run data get storage computer:cpu rs2_val
execute if score _a alu matches 0.. if score _b alu matches 0.. run return run data modify storage computer:alu result set compute default integer computer:alu/mulh_fast
execute if score _a alu matches 0.. run return run data modify storage computer:alu result set compute default integer computer:alu/mulhsu_neg
execute if score _b alu matches 0.. run return run data modify storage computer:alu result set compute default integer computer:alu/mulhu_add_b

execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer computer:alu/mulhu_try
execute if score _ok alu matches 1 run return 0
data modify storage computer:alu result set compute default integer computer:alu/mulhu_wrap

