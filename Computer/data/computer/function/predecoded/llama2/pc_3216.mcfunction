# beq x11, x15, 916
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3220
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4132
return 1
