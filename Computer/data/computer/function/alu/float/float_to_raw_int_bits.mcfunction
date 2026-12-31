# Inputs: computer:alu a (float)
# Outputs: computer:alu result (int)
# public static int floatToRawIntBits(float a) {
# |a| = 2^e * [1, 2): e from the highest bit of floor(|a| * 2^k) (data get with a scale), k chosen by windows of
# 31 bits; then the bits in one number provider. NaN and infinities: float_to_raw_int_bits_special. -0.0 gives 0.
data modify storage computer:alu _fabs set compute default float computer:alu/float_bits_abs
execute store result score _fx alu run data get storage computer:alu a
execute store result storage computer:alu _fsign int -2147483648 if score _fx alu matches ..-1
execute store result score _fx alu run data get storage computer:alu _fabs 2147483648
execute if score _fx alu matches 2147483647 run return run function computer:alu/float/float_to_raw_int_bits_large
execute if score _fx alu matches 0 run return run function computer:alu/float/float_to_raw_int_bits_small
data modify storage computer:alu _fk set value 31
function computer:alu/float/float_to_raw_int_bits_normal
