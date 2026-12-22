# beq x27, x0, 40
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 5524
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5560
return 1
