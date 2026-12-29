# beq x8, x15, 648
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3272
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3916
return 1
