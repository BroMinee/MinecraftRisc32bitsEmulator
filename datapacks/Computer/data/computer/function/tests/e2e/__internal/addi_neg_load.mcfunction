data modify storage computer:ram_0 value set value -1048429
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -1015661
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -2064237
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -3112813
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value -4161389
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value -5209965
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 33587347
data remove storage computer:ram_24 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/addi_neg"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 28
scoreboard players set predecoded alu 1
