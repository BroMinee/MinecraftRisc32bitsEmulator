# bge x26, x21, 540
execute store result score _rs1 alu run data get storage computer:cpu x26
execute store result score _rs2 alu run data get storage computer:cpu x21
data modify storage computer:cpu pc set value 1864
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2400
return 1
