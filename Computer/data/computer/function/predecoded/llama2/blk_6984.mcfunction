# 32 instructions, from pc 6984 to 7108
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fadd.s f13, f14, f13
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f13",c:"f13",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# lui x14, 12288
data modify storage computer:cpu x14 set value 12288
# flw f12, 164(x14)
data modify storage computer:cpu pc set value 6992
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},164]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:164}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# lui x14, 12288
data modify storage computer:cpu x14 set value 12288
# flw f14, 168(x14)
data modify storage computer:cpu pc set value 7000
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},168]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:168}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fcvt.w.s x14, f13
data modify storage computer:cpu pc set value 7004
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x13, 12288
data modify storage computer:cpu x13 set value 12288
# flw f3, 136(x15)
data modify storage computer:cpu pc set value 7012
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:136}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fcvt.s.w f10, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f10 set from storage computer:alu result
# flw f5, 176(x13)
data modify storage computer:cpu pc set value 7020
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},176]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:176}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# fnmsub f10, f10, f12, f15
data modify storage computer:cpu pc set value 7028
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f10",b:"f12",c:"f15",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# lui x13, 12288
data modify storage computer:cpu x13 set value 12288
# flw f13, 144(x13)
data modify storage computer:cpu pc set value 7036
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:144}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f4, 180(x15)
data modify storage computer:cpu pc set value 7040
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},180]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:180}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# lui x13, 12288
data modify storage computer:cpu x13 set value 12288
# fdiv.s f14, f10, f14
data modify storage computer:cpu pc set value 7048
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f14",c:"f14",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f7, f10, f3
data modify storage computer:cpu pc set value 7052
data modify storage computer:cpu f7 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]}
execute if data storage computer:cpu {f7:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f10",b:"f3",c:"f3",rd:"f7"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f10, f13
data modify storage computer:cpu pc set value 7056
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f10",b:"f13",c:"f13",rd:"f15"}
execute if score error stats matches 1.. run return 1
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f6, 172(x13)
data modify storage computer:cpu pc set value 7064
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},172]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:172}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f2, 184(x15)
data modify storage computer:cpu pc set value 7068
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},184]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:184}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmul.s f7, f7, f10
data modify storage computer:cpu pc set value 7072
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f7",b:"f10",c:"f10",rd:"f7"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# fdiv.s f5, f10, f5
data modify storage computer:cpu pc set value 7076
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f5",c:"f5",rd:"f5"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# fmul.s f6, f10, f6
data modify storage computer:cpu pc set value 7080
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f10",b:"f6",c:"f6",rd:"f6"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f0, 192(x15)
data modify storage computer:cpu pc set value 7088
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},192]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:192}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fadd.s f15, f15, f7
data modify storage computer:cpu pc set value 7092
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f7",c:"f7",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f11, 196(x15)
data modify storage computer:cpu pc set value 7100
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},196]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:196}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fdiv.s f4, f10, f4
data modify storage computer:cpu pc set value 7104
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f4",c:"f4",rd:"f4"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
data modify storage computer:cpu pc set value 7112
return 1
