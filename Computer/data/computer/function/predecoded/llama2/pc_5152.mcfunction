# bne x28, x6, -140
execute store result score _rs1 alu run data get storage computer:cpu x28
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 5156
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5012
return 1
