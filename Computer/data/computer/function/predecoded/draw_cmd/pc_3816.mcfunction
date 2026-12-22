# bne x9, x27, -252
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 3820
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3564
return 1
