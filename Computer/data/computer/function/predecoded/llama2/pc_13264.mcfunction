# beq x10, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 13268
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 13296
return 1
