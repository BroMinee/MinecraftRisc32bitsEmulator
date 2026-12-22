# beq x15, x14, -1040
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 2732
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1688
return 1
