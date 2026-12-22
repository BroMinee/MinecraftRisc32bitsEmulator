# beq x5, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 5308
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5312
return 1
