# bge x0, x13, 3080
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 1904
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4980
return 1
