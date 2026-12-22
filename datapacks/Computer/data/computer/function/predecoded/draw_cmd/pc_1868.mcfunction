# bge x0, x22, 1308
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 1872
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3176
return 1
