# blt x0, x25, 224
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 4672
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4892
return 1
