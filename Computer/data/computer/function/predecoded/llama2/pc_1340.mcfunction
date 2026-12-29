# bne x10, x11, -20
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1344
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1320
return 1
