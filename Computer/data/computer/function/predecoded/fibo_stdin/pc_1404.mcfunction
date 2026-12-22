# beq x14, x0, 40
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1408
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1444
return 1
