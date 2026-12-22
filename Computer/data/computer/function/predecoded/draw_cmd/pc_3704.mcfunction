# bge x17, x14, 8
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3708
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3712
return 1
