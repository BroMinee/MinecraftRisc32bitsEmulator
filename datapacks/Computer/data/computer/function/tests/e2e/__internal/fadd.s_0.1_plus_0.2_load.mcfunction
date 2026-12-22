data modify storage computer:ram_0 value set value 1036832951
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -858750829
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -268402605
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 1045221687
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value -858717933
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value -268369709
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1077587
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 61907
data remove storage computer:ram_28 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fadd.s_0.1_plus_0.2"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 32
scoreboard players set predecoded alu 1
