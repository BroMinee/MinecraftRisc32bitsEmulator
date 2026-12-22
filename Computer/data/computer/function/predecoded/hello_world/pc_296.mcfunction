# beq x11, x0, 304
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 300
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 600
return 1
