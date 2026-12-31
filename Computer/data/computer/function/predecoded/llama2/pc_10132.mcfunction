# beq x24, x0, 728
execute store result score _rs1 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 10136
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10860
return 1
