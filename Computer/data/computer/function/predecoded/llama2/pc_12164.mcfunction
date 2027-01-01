# bge x30, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 12168
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 12196
return 1
