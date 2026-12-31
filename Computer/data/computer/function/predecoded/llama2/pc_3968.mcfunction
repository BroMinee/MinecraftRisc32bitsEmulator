# bne x24, x15, -20
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3972
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3948
return 1
