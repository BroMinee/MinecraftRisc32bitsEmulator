# 32 instructions, from pc 11208 to 11332
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# flw f12, -792(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-792]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-792}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:11208,next:11212,rd:"f12",rest:31}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f12 set from storage computer:alu result
# flw f1, -804(x13)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-804]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:-804}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:11212,next:11216,rd:"f1",rest:30}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# flw f16, -788(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-788]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-788}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:11220,next:11224,rd:"f16",rest:28}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f16 set from storage computer:alu result
# fmul.s f7, f7, f14
data modify storage computer:cpu pc set value 11224
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f7",b:"f14",c:"f14",rd:"f7"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# fdiv.s f2, f10, f2
data modify storage computer:cpu pc set value 11228
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f2",c:"f2",rd:"f2"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmul.s f1, f10, f1
data modify storage computer:cpu pc set value 11232
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f10",b:"f1",c:"f1",rd:"f1"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsgnj.s f14, f13, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fsgnj.s
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# fmul.s f6, f6, f7
data modify storage computer:cpu pc set value 11244
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f6",b:"f7",c:"f7",rd:"f6"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# fadd.s f15, f7, f15
data modify storage computer:cpu pc set value 11248
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f7",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f0, f10, f0
data modify storage computer:cpu pc set value 11252
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f0",c:"f0",rd:"f0"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fmul.s f5, f5, f6
data modify storage computer:cpu pc set value 11256
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f5",b:"f6",c:"f6",rd:"f5"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# fadd.s f15, f6, f15
data modify storage computer:cpu pc set value 11260
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f6",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f11, f10, f11
data modify storage computer:cpu pc set value 11264
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f11",c:"f11",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fmul.s f4, f4, f5
data modify storage computer:cpu pc set value 11268
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f4",b:"f5",c:"f5",rd:"f4"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# fadd.s f15, f15, f5
data modify storage computer:cpu pc set value 11272
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f5",c:"f5",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f2, f2, f4
data modify storage computer:cpu pc set value 11276
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f2",b:"f4",c:"f4",rd:"f2"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fdiv.s f12, f10, f12
data modify storage computer:cpu pc set value 11280
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f12",c:"f12",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fadd.s f15, f15, f4
data modify storage computer:cpu pc set value 11284
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f4",c:"f4",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f1, f1, f2
data modify storage computer:cpu pc set value 11288
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f1",b:"f2",c:"f2",rd:"f1"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fadd.s f15, f15, f2
data modify storage computer:cpu pc set value 11292
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f2",c:"f2",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f10, f10, f16
data modify storage computer:cpu pc set value 11296
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f16",c:"f16",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# fmul.s f0, f0, f1
data modify storage computer:cpu pc set value 11300
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f1",c:"f1",rd:"f0"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fadd.s f15, f15, f1
data modify storage computer:cpu pc set value 11304
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f1",c:"f1",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f11, f11, f0
data modify storage computer:cpu pc set value 11308
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f11",b:"f0",c:"f0",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fadd.s f15, f15, f0
data modify storage computer:cpu pc set value 11312
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f0",c:"f0",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f12, f12, f11
data modify storage computer:cpu pc set value 11316
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f12",b:"f11",c:"f11",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fadd.s f15, f15, f11
data modify storage computer:cpu pc set value 11320
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f11",c:"f11",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f15, f15, f12
data modify storage computer:cpu pc set value 11324
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f12",c:"f12",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f10, f10, f12, f15
data modify storage computer:cpu pc set value 11328
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f10",b:"f12",c:"f15",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# bge x0, x14, 148
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 11336
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 11480
return 1
