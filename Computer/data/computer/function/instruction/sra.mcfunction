#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int sra(int rs1, int rs2) { return SafeAdderInt.shrS(rs1, SafeAdderInt.maskLowBits(rs2, 5)); }

##!execute store result storage computer:alu result int 1 run compute-java shr_s computer:cpu rs1_val computer:cpu rs2_val
##!return 0

function computer:debug/print_log {"message": {"text": "Running sra", "color":"gold"}}

data modify storage computer:alu result set compute default integer computer:alu/sra_var

