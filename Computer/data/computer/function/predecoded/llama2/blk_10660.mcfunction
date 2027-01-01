# 11 instructions, from pc 10660 to 10700
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# fdiv.s f13, f10, f13
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f13",c:"f13",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fadd.s f14, f14, f15
data modify storage computer:cpu pc set value 10664
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f15",c:"f15",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f11, f11, f15
data modify storage computer:cpu pc set value 10668
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f11",b:"f15",c:"f15",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fdiv.s f3, f10, f3
data modify storage computer:cpu pc set value 10672
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f3",c:"f3",rd:"f3"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fadd.s f14, f14, f11
data modify storage computer:cpu pc set value 10676
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f11",c:"f11",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f12, f12, f11
data modify storage computer:cpu pc set value 10680
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f12",b:"f11",c:"f11",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fadd.s f14, f14, f12
data modify storage computer:cpu pc set value 10684
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f12",c:"f12",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f10, f13, f12
data modify storage computer:cpu pc set value 10688
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f12",c:"f12",rd:"f10"}
execute if score error stats matches 1.. run return 1
# fadd.s f14, f14, f10
data modify storage computer:cpu pc set value 10692
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f10",c:"f10",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmadd f10, f3, f10, f14
data modify storage computer:cpu pc set value 10696
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f3",b:"f10",c:"f14",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 10700
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
