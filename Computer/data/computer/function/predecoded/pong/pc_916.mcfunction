# blt x16, x15, 708
execute store result score _rs1 alu run data get storage computer:cpu x16
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 920
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1624
return 1
