# beq x29, x0, 1008
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 3020
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4024
return 1
