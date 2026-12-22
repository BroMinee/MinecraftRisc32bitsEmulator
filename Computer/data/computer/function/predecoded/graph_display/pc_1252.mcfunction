# beq x20, x23, 2032
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 1256
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3284
return 1
