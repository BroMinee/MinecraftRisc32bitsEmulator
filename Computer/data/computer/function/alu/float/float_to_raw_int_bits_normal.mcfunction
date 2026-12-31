# Bits of a normal float for float_to_raw_int_bits: mantissa = |a| * 2^(23 - e) - 2^23, exponent field = e + 127
function computer:alu/float/float_to_raw_int_bits_highbit
data modify storage computer:alu result set compute default integer computer:alu/float_bits_normal
