data modify storage computer:ram_0 value set value 4194451
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 275
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 1114387
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 2159715
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 19
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 1114387
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value -31392029
data remove storage computer:ram_24 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/bgeu_forward_backward"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 28
scoreboard players set predecoded alu 1
