# bne x14, x10, 3636
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 780
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4412
return 1
