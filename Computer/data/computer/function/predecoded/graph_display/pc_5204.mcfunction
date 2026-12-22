# bne x31, x17, -556
execute store result score _rs1 alu run data get storage computer:cpu x31
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 5208
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4648
return 1
