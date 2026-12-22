# beq x11, x0, -280
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 524
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 240
return 1
