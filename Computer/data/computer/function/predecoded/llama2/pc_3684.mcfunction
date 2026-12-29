# blt x28, x25, -24
execute store result score _rs1 alu run data get storage computer:cpu x28
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3688
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3660
return 1
