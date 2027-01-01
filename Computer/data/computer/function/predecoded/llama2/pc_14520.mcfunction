# beq x15, x0, 36
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 14524
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 14556
return 1
