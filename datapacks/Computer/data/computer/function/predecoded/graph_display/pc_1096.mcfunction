# bne x29, x15, -456
execute store result score _rs1 alu run data get storage computer:cpu x29
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1100
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 640
return 1
