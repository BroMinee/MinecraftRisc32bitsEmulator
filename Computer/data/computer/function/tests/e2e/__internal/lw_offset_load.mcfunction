data modify storage computer:ram_0 value set value 4194451
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 41219
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -4152957
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 4235779
data remove storage computer:ram_12 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/lw_offset"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 16
scoreboard players set predecoded alu 1
