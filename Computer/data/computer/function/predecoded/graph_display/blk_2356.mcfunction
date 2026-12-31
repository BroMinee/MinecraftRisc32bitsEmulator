# 23 instructions, from pc 2356 to 2444
execute unless score _n_cycles Time matches 23.. run return fail
scoreboard players remove _n_cycles Time 23
scoreboard players add cycle stats 23
scoreboard players add pc_predecoded_hit alu 23
# fmul.s f9, f19, f9
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f19",b:"f9",c:"f9",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# fdiv.s f19, f14, f23
data modify storage computer:cpu pc set value 2360
data modify storage computer:cpu f19 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f23"}}
execute if data storage computer:cpu {f19:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f23",c:"f23",rd:"f19"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f15, f9
data modify storage computer:cpu pc set value 2364
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f9",c:"f9",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f21, f21, f9
data modify storage computer:cpu pc set value 2368
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f21",b:"f9",c:"f9",rd:"f21"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# fdiv.s f9, f14, f22
data modify storage computer:cpu pc set value 2372
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f22"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f22",c:"f22",rd:"f9"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f15, f21
data modify storage computer:cpu pc set value 2376
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f21",c:"f21",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f20, f20, f21
data modify storage computer:cpu pc set value 2380
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f20",b:"f21",c:"f21",rd:"f20"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# fdiv.s f8, f14, f8
data modify storage computer:cpu pc set value 2384
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f8",c:"f8",rd:"f8"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fadd.s f15, f15, f20
data modify storage computer:cpu pc set value 2388
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f20",c:"f20",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f19, f19, f20
data modify storage computer:cpu pc set value 2392
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f19",b:"f20",c:"f20",rd:"f19"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# fdiv.s f29, f14, f29
data modify storage computer:cpu pc set value 2396
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f29",c:"f29",rd:"f29"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# fadd.s f15, f15, f19
data modify storage computer:cpu pc set value 2400
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f19",c:"f19",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f9, f9, f19
data modify storage computer:cpu pc set value 2404
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f9",b:"f19",c:"f19",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# fdiv.s f14, f14, f18
data modify storage computer:cpu pc set value 2408
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f18",c:"f18",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fadd.s f15, f15, f9
data modify storage computer:cpu pc set value 2412
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f9",c:"f9",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f8, f8, f9
data modify storage computer:cpu pc set value 2416
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f8",b:"f9",c:"f9",rd:"f8"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fadd.s f15, f15, f8
data modify storage computer:cpu pc set value 2420
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f8",c:"f8",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f29, f29, f8
data modify storage computer:cpu pc set value 2424
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f29",b:"f8",c:"f8",rd:"f29"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# fadd.s f15, f15, f29
data modify storage computer:cpu pc set value 2428
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f29",c:"f29",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f29, f29, f14, f15
data modify storage computer:cpu pc set value 2432
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f29",b:"f14",c:"f15",rd:"f29"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# flt.s x27, f29, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/flt.s
data modify storage computer:cpu x27 set from storage computer:alu result
# fsgnj.s f14, f29, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fsgnj.s
data modify storage computer:cpu f14 set from storage computer:alu result
# beq x27, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 2448
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2452
return 1
