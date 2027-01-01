# bne x23, x15, -1648
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4968
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3316
return 1
