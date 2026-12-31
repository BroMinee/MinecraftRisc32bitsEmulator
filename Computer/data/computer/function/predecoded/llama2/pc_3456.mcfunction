# bne x15, x14, 688
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3460
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4144
return 1
