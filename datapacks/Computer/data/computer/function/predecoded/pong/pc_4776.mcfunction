# beq x6, x0, -388
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 4780
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4388
return 1
