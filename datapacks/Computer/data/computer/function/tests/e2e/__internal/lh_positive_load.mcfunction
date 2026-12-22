data modify storage computer:ram_0 value set value 268501267
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 4227
data remove storage computer:ram_4 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/lh_positive"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 8
scoreboard players set predecoded alu 1
