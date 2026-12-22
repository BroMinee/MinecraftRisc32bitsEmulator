# beq x14, x6, 1148
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 7840
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 8984
return 1
