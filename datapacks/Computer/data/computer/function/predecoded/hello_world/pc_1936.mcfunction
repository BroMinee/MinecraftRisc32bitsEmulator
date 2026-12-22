# blt x25, x19, -60
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 1940
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1876
return 1
