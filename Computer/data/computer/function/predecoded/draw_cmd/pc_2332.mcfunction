# bge x23, x10, -832
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 2336
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1500
return 1
