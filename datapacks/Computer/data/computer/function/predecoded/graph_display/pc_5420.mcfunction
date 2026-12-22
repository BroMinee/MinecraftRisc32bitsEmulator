# beq x11, x31, 60
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 5424
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5480
return 1
