# beq x13, x0, 788
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 1028
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1812
return 1
