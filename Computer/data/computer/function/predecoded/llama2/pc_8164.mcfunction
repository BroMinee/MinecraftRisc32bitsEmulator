# beq x15, x0, -480
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 8168
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 7684
return 1
