# beq x14, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4696
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4700
return 1
