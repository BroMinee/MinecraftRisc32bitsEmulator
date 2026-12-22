# beq x6, x0, -72
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 1552
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1476
return 1
