# beq x24, x13, 1648
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 3316
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4960
return 1
