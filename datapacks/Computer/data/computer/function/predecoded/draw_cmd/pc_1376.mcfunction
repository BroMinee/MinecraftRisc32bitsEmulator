# bge x24, x25, 8
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 1380
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1384
return 1
