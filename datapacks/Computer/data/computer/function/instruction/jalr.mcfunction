#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu imm
# Output: computer:alu result (target address)
# static int jalr(int rs1, int imm) { return SafeAdderInt.clearBit0(SafeAdderInt.add(rs1, imm)); }


##!execute store result storage computer:alu result int 1 run compute-java add computer:cpu rs1_val computer:cpu imm
##!data modify storage computer:alu b set value -2
##!execute store result storage computer:alu result int 1 run compute-java and computer:alu result computer:alu b
##!return 0

function computer:debug/print_log {"message": {"text": "Running jalr", "color":"gold"}}

data modify storage computer:alu a set from storage computer:cpu rs1_val
data modify storage computer:alu b set from storage computer:cpu imm
function computer:alu/int/add
data modify storage computer:alu a set from storage computer:alu result
function computer:alu/int/clear_bit0

