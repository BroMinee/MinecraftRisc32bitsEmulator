# beq x23, x13, 944
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 3300
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4240
return 1
