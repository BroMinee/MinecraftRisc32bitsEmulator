# bge x13, x10, 104
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 1776
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1876
return 1
