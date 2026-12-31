# blt x17, x13, -660
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6152
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5488
return 1
