# beq x12, x15, -1136
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 12784
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 11644
return 1
