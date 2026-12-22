# bne x17, x14, -288
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1028
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 736
return 1
