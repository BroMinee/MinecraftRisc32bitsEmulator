# blt x15, x10, -32
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 4820
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4784
return 1
