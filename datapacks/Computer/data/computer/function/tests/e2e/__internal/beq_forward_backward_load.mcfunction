data modify storage computer:ram_0 value set value 147
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 275
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 4194707
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 2151523
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 19
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 1114387
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1081491
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 3212387
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -31421725
data remove storage computer:ram_32 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/beq_forward_backward"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 36
scoreboard players set predecoded alu 1
