data modify storage computer:ram_0 value set value -1352666953
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 1352724791
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 2146739
data remove storage computer:ram_8 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/xor"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 12
scoreboard players set predecoded alu 1
