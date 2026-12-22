# bge x11, x17, 8
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 1388
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1392
return 1
