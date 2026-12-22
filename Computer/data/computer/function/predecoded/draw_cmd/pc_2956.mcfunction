# bge x17, x15, 8
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2960
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2964
return 1
