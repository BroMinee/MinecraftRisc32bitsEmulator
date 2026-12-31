# beq x14, x24, 20
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 3808
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3824
return 1
