# 32 instructions, from pc 2756 to 2880
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fadd.s f15, f15, f14
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f14",c:"f14",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f6, 136(x15)
data modify storage computer:cpu pc set value 2760
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:136}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f7, 196(x15)
data modify storage computer:cpu pc set value 2768
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},196]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:196}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# fcvt.w.s x13, f15
data modify storage computer:cpu pc set value 2776
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# flw f5, 200(x15)
data modify storage computer:cpu pc set value 2780
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},200]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:200}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# fcvt.s.w f14, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f29, 204(x15)
data modify storage computer:cpu pc set value 2792
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},204]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:204}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x15, x13, 127
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},127]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:127}
data modify storage computer:cpu x15 set from storage computer:alu result
# fnmadd f14, f14, f9, f13
data modify storage computer:cpu pc set value 2800
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fnmadd",a:"f14",b:"f9",c:"f13",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# slli x15, x15, 23
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":256},8388608]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":256},"right":2},-2147483648]}]}
# sw x15, 8(x2)
data modify storage computer:cpu pc set value 2808
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2812,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2812,rest:18}
# addi x15, x0, -126
data modify storage computer:cpu x15 set value -126
# fdiv.s f16, f14, f4
data modify storage computer:cpu pc set value 2816
data modify storage computer:cpu f16 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}}
execute if data storage computer:cpu {f16:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f4",c:"f4",rd:"f16"}
execute if score error stats matches 1.. run return 1
# fmul.s f28, f14, f6
data modify storage computer:cpu pc set value 2820
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f6",c:"f6",rd:"f28"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f14, f12
data modify storage computer:cpu pc set value 2824
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f12",c:"f12",rd:"f15"}
execute if score error stats matches 1.. run return 1
# fmul.s f20, f14, f3
data modify storage computer:cpu pc set value 2828
data modify storage computer:cpu f20 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]}
execute if data storage computer:cpu {f20:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f3",c:"f3",rd:"f20"}
execute if score error stats matches 1.. run return 1
# fmul.s f17, f14, f10
data modify storage computer:cpu pc set value 2832
data modify storage computer:cpu f17 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]}
execute if data storage computer:cpu {f17:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f10",c:"f10",rd:"f17"}
execute if score error stats matches 1.. run return 1
# fmul.s f28, f28, f14
data modify storage computer:cpu pc set value 2836
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f28",b:"f14",c:"f14",rd:"f28"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f28 set from storage computer:alu result
# fdiv.s f31, f14, f2
data modify storage computer:cpu pc set value 2840
data modify storage computer:cpu f31 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f31:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f2",c:"f2",rd:"f31"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f28, f15
data modify storage computer:cpu pc set value 2844
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f28",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f30, f14, f1
data modify storage computer:cpu pc set value 2848
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f1",c:"f1",rd:"f30"}
execute if score error stats matches 1.. run return 1
# fmul.s f16, f16, f28
data modify storage computer:cpu pc set value 2852
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f16",b:"f28",c:"f28",rd:"f16"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f16 set from storage computer:alu result
# fdiv.s f28, f14, f0
data modify storage computer:cpu pc set value 2856
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f0",c:"f0",rd:"f28"}
execute if score error stats matches 1.. run return 1
# fmul.s f20, f20, f16
data modify storage computer:cpu pc set value 2860
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f20",b:"f16",c:"f16",rd:"f20"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# fadd.s f15, f16, f15
data modify storage computer:cpu pc set value 2864
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f16",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f16, f14, f11
data modify storage computer:cpu pc set value 2868
data modify storage computer:cpu f16 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}}
execute if data storage computer:cpu {f16:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f11",c:"f11",rd:"f16"}
execute if score error stats matches 1.. run return 1
# fmul.s f31, f31, f20
data modify storage computer:cpu pc set value 2872
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f31",b:"f20",c:"f20",rd:"f31"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fadd.s f15, f20, f15
data modify storage computer:cpu pc set value 2876
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f20",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f7, f14, f7
data modify storage computer:cpu pc set value 2880
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f7",c:"f7",rd:"f7"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
data modify storage computer:cpu pc set value 2884
return 1
