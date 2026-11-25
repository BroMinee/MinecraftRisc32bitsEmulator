#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int mulhsu(int rs1, int rs2) { return SafeAdderInt.mulhsu(rs1, rs2); }


##!compute-java mul_long_mixed computer:cpu rs1_val computer:cpu rs2_val computer:alu result_long
##!execute store result storage computer:alu result int 1 run data get storage computer:alu result_long 0.000000000232830644
##!return 0

function computer:debug/print_log {"message": {"text": "Running mulhsu", "color":"gold"}}

data modify storage computer:alu a set from storage computer:cpu rs1_val
data modify storage computer:alu b set from storage computer:cpu rs2_val
function computer:alu/int/mulhsu

