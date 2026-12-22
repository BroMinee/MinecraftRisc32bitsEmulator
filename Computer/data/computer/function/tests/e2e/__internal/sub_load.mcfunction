data modify storage computer:ram_0 value set value 32506003
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 1048851
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 1074856371
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 1075872307
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 1076986547
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 1073742643
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1077019571
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 1078035507
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value 1082229939
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 1077151027
data remove storage computer:ram_36 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/sub"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 40
scoreboard players set predecoded alu 1
