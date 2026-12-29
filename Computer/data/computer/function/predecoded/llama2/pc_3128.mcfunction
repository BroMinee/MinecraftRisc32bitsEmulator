# bge x0, x17, 1128
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 3132
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4256
return 1
