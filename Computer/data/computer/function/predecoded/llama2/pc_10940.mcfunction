# beq x12, x0, 132
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 10944
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11072
return 1
