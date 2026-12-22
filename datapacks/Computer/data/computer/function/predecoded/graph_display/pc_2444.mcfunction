# beq x27, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 2448
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2452
return 1
