# beq x24, x0, 728
execute store result score _rs1 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 13440
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 14164
return 1
