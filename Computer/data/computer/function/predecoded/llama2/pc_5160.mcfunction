# bge x17, x13, 1084
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 5164
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6244
return 1
