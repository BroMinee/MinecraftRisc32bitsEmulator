data modify storage computer:ram_0 value set value 1036832951
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -858750829
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -268402605
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 1035329847
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value -758054637
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value -268369709
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1077587
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 61907
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -1107443529
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 1557168275
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value -268402605
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value -1110601417
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value 1428226323
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value -268369709
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value 1077843
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value 62163
data remove storage computer:ram_60 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fadd.s_same_exponent"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 64
scoreboard players set predecoded alu 1
