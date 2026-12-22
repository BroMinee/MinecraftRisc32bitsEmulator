# beq x16, x0, -3760
execute store result score _rs1 alu run data get storage computer:cpu x16
data modify storage computer:cpu pc set value 4268
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 504
return 1
