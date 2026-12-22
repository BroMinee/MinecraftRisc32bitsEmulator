# beq x27, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 1596
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1624
return 1
