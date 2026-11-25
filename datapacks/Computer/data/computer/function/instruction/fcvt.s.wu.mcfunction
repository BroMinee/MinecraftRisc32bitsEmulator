#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val (unsigned int as signed)
# Output: computer:alu result (float)
# static float fcvt_s_wu(int rs1) { return unsignedIntToFloat(rs1); }


##!compute-java unsigned_int_to_float computer:cpu rs1_val computer:alu result
##!return 0

function computer:debug/print_log {"message": {"text": "Running fcvt.s.wu", "color":"gold"}}

data modify storage computer:alu a set from storage computer:cpu rs1_val
function computer:alu/float/unsigned_int_to_float

