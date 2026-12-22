# blt x23, x5, 1868
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 1512
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3376
return 1
