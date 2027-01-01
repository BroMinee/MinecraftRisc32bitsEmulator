# bne x12, x11, -16
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 14832
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 14812
return 1
