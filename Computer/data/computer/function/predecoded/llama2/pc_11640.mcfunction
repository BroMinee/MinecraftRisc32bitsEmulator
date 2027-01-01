# bne x15, x17, -28
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 11644
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 11612
return 1
