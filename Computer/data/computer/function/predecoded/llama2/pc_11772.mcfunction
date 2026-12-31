# beq x31, x30, 200
execute store result score _rs1 alu run data get storage computer:cpu x31
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 11776
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 11972
return 1
