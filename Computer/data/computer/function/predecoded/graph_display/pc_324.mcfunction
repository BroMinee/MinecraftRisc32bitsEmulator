# beq x5, x29, 540
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 328
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 864
return 1
