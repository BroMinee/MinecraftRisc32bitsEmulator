# beq x6, x11, 64
execute store result score _rs1 alu run data get storage computer:cpu x6
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1660
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1720
return 1
