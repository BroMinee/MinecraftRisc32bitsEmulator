# bne x23, x20, -40
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x20
data modify storage computer:cpu pc set value 4520
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4476
return 1
