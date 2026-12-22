# bge x26, x20, 548
execute store result score _rs1 alu run data get storage computer:cpu x26
execute store result score _rs2 alu run data get storage computer:cpu x20
data modify storage computer:cpu pc set value 3648
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4192
return 1
