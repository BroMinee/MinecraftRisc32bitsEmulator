# beq x8, x22, 1772
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 3384
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5152
return 1
