# bne x12, x15, -864
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1928
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1060
return 1
