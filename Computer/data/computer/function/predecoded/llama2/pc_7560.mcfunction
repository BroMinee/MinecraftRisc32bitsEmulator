# bne x8, x19, -40
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 7564
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 7520
return 1
