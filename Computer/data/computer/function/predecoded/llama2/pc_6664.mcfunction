# bge x17, x13, -784
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6668
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5880
return 1
