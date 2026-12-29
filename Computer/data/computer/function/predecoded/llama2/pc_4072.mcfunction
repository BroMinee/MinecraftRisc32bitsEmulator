# beq x15, x30, -1232
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 4076
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2840
return 1
