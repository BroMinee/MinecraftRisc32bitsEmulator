# beq x12, x0, 236
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 11980
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 12212
return 1
