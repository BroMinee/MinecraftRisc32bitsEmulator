# beq x9, x15, 104
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3816
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3916
return 1
