# beq x13, x0, 192
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 5720
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5908
return 1
