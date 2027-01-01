# blt x20, x25, -40
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 4952
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4908
return 1
