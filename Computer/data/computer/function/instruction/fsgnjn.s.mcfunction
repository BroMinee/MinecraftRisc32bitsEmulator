#!jvmtimer end _dispatcher
# Input:  computer:cpu rs1_val, computer:cpu rs2_val (float)
# Output: computer:alu result (float)
# f[rd] = intBitsToFloat(copyNegatedSignBit(floatToRawIntBits(f[r1]), floatToRawIntBits(f[r2])))
# |f[rs1]| with the opposite sign of f[rs2], read with data get (-0.0 counts as positive, as before)


##!execute store result storage computer:alu result int 1 run compute-java float_to_raw_int_bits computer:cpu rs1_val
##!data modify storage computer:alu b set value 2147483647
##!execute store result storage computer:cpu _bits1 int 1 run compute-java and computer:alu result computer:alu b
##!execute store result storage computer:alu result int 1 run compute-java float_to_raw_int_bits computer:cpu rs2_val
##!data modify storage computer:alu b set value -1
##!execute store result storage computer:alu result int 1 run compute-java xor computer:alu result computer:alu b
##!data modify storage computer:alu b set value -2147483648
##!execute store result storage computer:alu result int 1 run compute-java and computer:alu result computer:alu b
##!execute store result storage computer:alu result int 1 run compute-java or computer:cpu _bits1 computer:alu result
##!compute-java int_bits_to_float computer:alu result computer:alu result
##!return 0

function computer:debug/print_log {"message": {"text": "Running fsgnjn.s", "color":"gold"}}

execute store result score _fs alu run data get storage computer:cpu rs2_val
execute if score _fs alu matches ..-1 run return run data modify storage computer:alu result set compute default float computer:alu/fsgnj_abs
data modify storage computer:alu result set compute default float computer:alu/fsgnj_neg_abs
