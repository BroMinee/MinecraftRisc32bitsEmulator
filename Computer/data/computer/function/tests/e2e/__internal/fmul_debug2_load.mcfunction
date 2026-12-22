data modify storage computer:ram_0 value set value -681340745
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -268402605
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 646979895
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -674168557
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value -268369709
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 269515731
data remove storage computer:ram_20 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fmul_debug2"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 24
scoreboard players set predecoded alu 1
