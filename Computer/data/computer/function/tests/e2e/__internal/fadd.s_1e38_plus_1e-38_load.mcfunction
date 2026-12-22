data modify storage computer:ram_0 value set value 2123788599
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 1771110675
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -268369709
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 1077587
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 61907
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 1065353655
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value -268336557
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 4223571
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value 160467
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 4256595
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value 1209299
data remove storage computer:ram_40 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fadd.s_1e38_plus_1e-38"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 44
scoreboard players set predecoded alu 1
