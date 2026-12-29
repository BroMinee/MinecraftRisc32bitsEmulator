# beq x14, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 5464
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5476
return 1
