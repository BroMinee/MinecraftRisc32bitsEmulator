# beq x17, x0, 52
execute store result score _rs1 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 9144
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 9192
return 1
