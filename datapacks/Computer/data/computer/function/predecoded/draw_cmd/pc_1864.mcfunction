# beq x22, x0, 268
execute store result score _rs1 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 1868
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2132
return 1
