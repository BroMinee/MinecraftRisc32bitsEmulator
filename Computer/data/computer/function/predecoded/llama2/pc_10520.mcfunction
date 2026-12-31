# beq x30, x11, 224
execute store result score _rs1 alu run data get storage computer:cpu x30
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 10524
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 10744
return 1
