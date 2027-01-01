# bge x0, x20, 1464
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x20
data modify storage computer:cpu pc set value 2408
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3868
return 1
