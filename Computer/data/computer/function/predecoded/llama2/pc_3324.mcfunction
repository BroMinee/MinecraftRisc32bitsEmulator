# bne x23, x0, 716
execute store result score _rs1 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 3328
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4040
return 1
