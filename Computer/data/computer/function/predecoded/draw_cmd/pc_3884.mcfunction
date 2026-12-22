# bne x15, x8, -384
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 3888
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3500
return 1
