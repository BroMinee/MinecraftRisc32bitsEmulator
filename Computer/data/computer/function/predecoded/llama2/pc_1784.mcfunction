# bge x13, x23, -64
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 1788
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1720
return 1
