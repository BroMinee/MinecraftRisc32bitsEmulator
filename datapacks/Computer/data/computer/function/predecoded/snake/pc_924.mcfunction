# beq x26, x23, 364
execute store result score _rs1 alu run data get storage computer:cpu x26
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 928
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1288
return 1
