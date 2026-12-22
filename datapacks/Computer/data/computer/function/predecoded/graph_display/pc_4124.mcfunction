# beq x29, x0, -2364
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 4128
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1760
return 1
