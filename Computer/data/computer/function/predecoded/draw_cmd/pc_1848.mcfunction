# bge x0, x26, 532
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x26
data modify storage computer:cpu pc set value 1852
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2380
return 1
