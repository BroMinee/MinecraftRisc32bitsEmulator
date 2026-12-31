# bne x24, x0, -608
execute store result score _rs1 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 11260
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10648
return 1
