# beq x14, x0, -168
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 6524
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6352
return 1
