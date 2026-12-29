# bne x15, x14, 488
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3308
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3792
return 1
