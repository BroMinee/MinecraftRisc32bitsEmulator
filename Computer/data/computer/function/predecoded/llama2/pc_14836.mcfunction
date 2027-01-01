# beq x12, x0, 236
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 14840
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 15072
return 1
