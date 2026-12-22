data modify storage computer:ram_0 value set value 1073737911
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 500203667
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -3785
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 2145452307
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 2145452307
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 34689459
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 35705395
data remove storage computer:ram_24 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/divu_p_n"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 28
scoreboard players set predecoded alu 1
