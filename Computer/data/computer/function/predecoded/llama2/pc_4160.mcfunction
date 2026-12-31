# beq x20, x15, 128
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4164
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4288
return 1
