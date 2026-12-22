data modify storage computer:ram_0 value set value 44040339
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -804192301
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 147
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -804192429
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 1048723
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value -804192557
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value -1048429
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value -804192685
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -2147483465
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value -804192813
data remove storage computer:ram_36 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fcvt.s.wu"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 40
scoreboard players set predecoded alu 1
