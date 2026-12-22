# beq x6, x0, -388
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 2148
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1756
return 1
