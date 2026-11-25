#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val
# Output: computer:alu result
# static int add(int rs1, int rs2) { return SafeAdderInt.add(rs1, rs2); }

##!execute store result storage computer:alu result int 1 run compute-java add computer:cpu rs1_val computer:cpu rs2_val
##!return 0

function computer:debug/print_log {"message": {"text": "Running add", "color":"gold"}}

data modify storage computer:alu a set from storage computer:cpu rs1_val
data modify storage computer:alu b set from storage computer:cpu rs2_val
function computer:alu/int/add

