# beq x10, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 124
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 136
return 1
