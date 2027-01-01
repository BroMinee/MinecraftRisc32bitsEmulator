# bne x9, x0, -580
execute store result score _rs1 alu run data get storage computer:cpu x9
data modify storage computer:cpu pc set value 4800
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4216
return 1
