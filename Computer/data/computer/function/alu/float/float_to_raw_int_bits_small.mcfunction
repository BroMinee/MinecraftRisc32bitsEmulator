# |a| < 2^-31 for float_to_raw_int_bits
data modify storage computer:alu _fk set value 62
execute store result score _fx alu run data get storage computer:alu _fabs 4611686018427387904
execute if score _fx alu matches 1..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
data modify storage computer:alu _fk set value 93
execute store result score _fx alu run data get storage computer:alu _fabs 9903520314283042199192993792
execute if score _fx alu matches 1..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
data modify storage computer:alu _fk set value 124
execute store result score _fx alu run data get storage computer:alu _fabs 21267647932558653966460912964485513216
execute if score _fx alu matches 1..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
data modify storage computer:alu _fk set value 126
execute store result score _fx alu run data get storage computer:alu _fabs 85070591730234615865843651857942052864
execute if score _fx alu matches 1..2147483646 run return run function computer:alu/float/float_to_raw_int_bits_normal
execute store result storage computer:alu _fx int 1 run data get storage computer:alu _fabs 713623846352979940529142984724747568191373312
execute store result score _fx alu run data get storage computer:alu _fx
execute if score _fx alu matches 0 run return run function computer:alu/float/float_to_raw_int_bits_zero
data modify storage computer:alu result set compute default integer computer:alu/float_bits_denormal
