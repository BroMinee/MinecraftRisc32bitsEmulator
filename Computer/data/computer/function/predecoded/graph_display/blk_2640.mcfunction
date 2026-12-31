# 18 instructions, from pc 2640 to 2708
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# fmul.s f20, f20, f21
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f20",b:"f21",c:"f21",rd:"f20"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# fdiv.s f8, f30, f8
data modify storage computer:cpu pc set value 2644
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f30",b:"f8",c:"f8",rd:"f8"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fadd.s f14, f14, f20
data modify storage computer:cpu pc set value 2648
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f20",c:"f20",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f19, f19, f20
data modify storage computer:cpu pc set value 2652
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f19",b:"f20",c:"f20",rd:"f19"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# fdiv.s f31, f30, f31
data modify storage computer:cpu pc set value 2656
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f30",b:"f31",c:"f31",rd:"f31"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fadd.s f14, f14, f19
data modify storage computer:cpu pc set value 2660
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f19",c:"f19",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f18, f18, f19
data modify storage computer:cpu pc set value 2664
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f18",b:"f19",c:"f19",rd:"f18"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# fdiv.s f15, f30, f15
data modify storage computer:cpu pc set value 2668
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f30",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f14, f14, f18
data modify storage computer:cpu pc set value 2672
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f18",c:"f18",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f8, f8, f18
data modify storage computer:cpu pc set value 2676
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f8",b:"f18",c:"f18",rd:"f8"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fdiv.s f30, f30, f9
data modify storage computer:cpu pc set value 2680
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f30",b:"f9",c:"f9",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fadd.s f14, f14, f8
data modify storage computer:cpu pc set value 2684
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f8",c:"f8",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f31, f31, f8
data modify storage computer:cpu pc set value 2688
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f31",b:"f8",c:"f8",rd:"f31"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fadd.s f14, f14, f31
data modify storage computer:cpu pc set value 2692
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f31",c:"f31",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f15, f15, f31
data modify storage computer:cpu pc set value 2696
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f15",b:"f31",c:"f31",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f14, f14, f15
data modify storage computer:cpu pc set value 2700
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f15",c:"f15",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmadd f15, f15, f30, f14
data modify storage computer:cpu pc set value 2704
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f30",c:"f14",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f14, f15, f29
data modify storage computer:cpu pc set value 2708
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f15",b:"f29",c:"f29",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2712
return 1
