# beq x15, x0, 40
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 9508
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 9544
return 1
