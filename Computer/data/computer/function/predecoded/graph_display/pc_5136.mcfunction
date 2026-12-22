# bge x21, x30, 488
execute store result score _rs1 alu run data get storage computer:cpu x21
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 5140
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5624
return 1
