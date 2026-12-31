# 19 instructions, from pc 5024 to 5096
execute unless score _n_cycles Time matches 19.. run return fail
scoreboard players remove _n_cycles Time 19
scoreboard players add cycle stats 19
scoreboard players add pc_predecoded_hit alu 19
# fadd.s f15, f15, f28
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f28",c:"f28",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f9, f9, f13
data modify storage computer:cpu pc set value 5028
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f9",b:"f13",c:"f13",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# fdiv.s f28, f14, f20
data modify storage computer:cpu pc set value 5032
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f20",c:"f20",rd:"f28"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f15, f13
data modify storage computer:cpu pc set value 5036
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f13",c:"f13",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f8, f8, f9
data modify storage computer:cpu pc set value 5040
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f8",b:"f9",c:"f9",rd:"f8"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fadd.s f15, f15, f9
data modify storage computer:cpu pc set value 5044
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f9",c:"f9",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f13, f14, f19
data modify storage computer:cpu pc set value 5048
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f19",c:"f19",rd:"f13"}
execute if score error stats matches 1.. run return 1
# fmul.s f31, f31, f8
data modify storage computer:cpu pc set value 5052
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f31",b:"f8",c:"f8",rd:"f31"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fadd.s f15, f15, f8
data modify storage computer:cpu pc set value 5056
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f8",c:"f8",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f14, f14, f18
data modify storage computer:cpu pc set value 5060
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f18",c:"f18",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f30, f30, f31
data modify storage computer:cpu pc set value 5064
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f30",b:"f31",c:"f31",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fadd.s f15, f15, f31
data modify storage computer:cpu pc set value 5068
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f31",c:"f31",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f28, f28, f30
data modify storage computer:cpu pc set value 5072
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f28",b:"f30",c:"f30",rd:"f28"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f28 set from storage computer:alu result
# fadd.s f15, f15, f30
data modify storage computer:cpu pc set value 5076
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f30",c:"f30",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f15, f15, f28
data modify storage computer:cpu pc set value 5080
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f28",c:"f28",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f13, f28
data modify storage computer:cpu pc set value 5084
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f28",c:"f28",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fadd.s f15, f15, f13
data modify storage computer:cpu pc set value 5088
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f13",c:"f13",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f13, f13, f14, f15
data modify storage computer:cpu pc set value 5092
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f13",b:"f14",c:"f15",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# bge x13, x15, 36
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5100
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5132
return 1
