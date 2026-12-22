# beq x11, x0, 72
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 564
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 632
return 1
