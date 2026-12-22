data modify storage computer:ram_0 value set value 8451
data remove storage computer:ram_0 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/lw"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 4
scoreboard players set predecoded alu 1
