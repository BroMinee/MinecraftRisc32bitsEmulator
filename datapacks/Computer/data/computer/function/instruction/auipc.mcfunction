#!jvmtimer end _dispatcher
# Input:  computer:cpu pc, computer:alu result (immU)
# Output: computer:alu result
# static int auipc(int pc, int imm) { return SafeAdderInt.add(pc, imm); }

##!execute store result storage computer:alu result int 1 run compute-java add computer:cpu pc computer:alu result
##!return 0

function computer:debug/print_log {"message": {"text": "Running auipc", "color":"gold"}}

data modify storage computer:alu a set from storage computer:cpu pc
data modify storage computer:alu b set from storage computer:alu result
function computer:alu/int/add

