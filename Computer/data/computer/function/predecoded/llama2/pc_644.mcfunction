# blt x9, x14, -48
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 648
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 596
return 1
