# beq x14, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3332
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3352
return 1
