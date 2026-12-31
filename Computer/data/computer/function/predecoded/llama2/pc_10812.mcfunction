# bne x24, x0, -608
execute store result score _rs1 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 10816
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10204
return 1
