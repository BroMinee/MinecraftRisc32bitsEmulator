# beq x11, x0, -1648
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 3168
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1516
return 1
