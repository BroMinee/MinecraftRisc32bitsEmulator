# beq x9, x15, 1868
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3288
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5152
return 1
