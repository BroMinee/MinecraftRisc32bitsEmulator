# beq x6, x22, -20
execute store result score _rs1 alu run data get storage computer:cpu x6
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 3252
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3228
return 1
