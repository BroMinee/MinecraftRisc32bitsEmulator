# beq x15, x0, -108
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4108
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3996
return 1
