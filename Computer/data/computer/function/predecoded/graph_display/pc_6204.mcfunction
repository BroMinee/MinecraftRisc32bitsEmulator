# bne x15, x12, 16
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 6208
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 6220
return 1
