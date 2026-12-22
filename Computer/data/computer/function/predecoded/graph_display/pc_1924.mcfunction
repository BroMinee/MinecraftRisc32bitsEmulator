# bne x29, x31, -20
execute store result score _rs1 alu run data get storage computer:cpu x29
execute store result score _rs2 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 1928
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1904
return 1
