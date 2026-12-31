# Inputs: computer:alu a (int bits)
# Outputs: computer:alu result (float)
# public static float intBitsToFloat(int a) {
# (2^23 + mantissa) * 2^(exponent field - 150), signed, in one number provider. NaN and infinities: int_bits_to_float_special
execute store result score _fe alu store result storage computer:alu _fe int 1 run compute default integer computer:alu/float_bits_exp
execute if score _fe alu matches 255 run return run function computer:alu/float/int_bits_to_float_special
execute if score _fe alu matches 0 run return run data modify storage computer:alu result set compute default float computer:alu/float_from_bits_denormal
data modify storage computer:alu result set compute default float computer:alu/float_from_bits_normal
