# bne x14, x15, 184
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3920
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4100
return 1
