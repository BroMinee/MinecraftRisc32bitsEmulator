# bge x0, x10, 496
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 13576
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 14068
return 1
