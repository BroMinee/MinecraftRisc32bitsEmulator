# blt x15, x25, 768
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 4280
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5044
return 1
