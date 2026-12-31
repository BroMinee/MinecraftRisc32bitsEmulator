# a is 0.0, -0.0, NaN or an infinity (computer:alu/float_bits_abs fails on the last two) for float_to_raw_int_bits
execute store success score _fx alu run compute default float computer:alu/float_bits_abs
execute if score _fx alu matches 0 run return run function computer:alu/float/float_to_raw_int_bits_special
data modify storage computer:alu result set value 0
