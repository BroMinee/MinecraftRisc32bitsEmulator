# 26 instructions, from pc 4708 to 4808
execute unless score _n_cycles Time matches 26.. run return fail
scoreboard players remove _n_cycles Time 26
scoreboard players add cycle stats 26
scoreboard players add pc_predecoded_hit alu 26
# lui x31, 12288
data modify storage computer:cpu x31 set value 12288
# lui x30, 12288
data modify storage computer:cpu x30 set value 12288
# lui x29, 12288
data modify storage computer:cpu x29 set value 12288
# lui x28, 12288
data modify storage computer:cpu x28 set value 12288
# lui x6, 12288
data modify storage computer:cpu x6 set value 12288
# lui x17, 12288
data modify storage computer:cpu x17 set value 12288
# lui x16, 12288
data modify storage computer:cpu x16 set value 12288
# lui x13, 12288
data modify storage computer:cpu x13 set value 12288
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f10, 148(x31)
data modify storage computer:cpu pc set value 4744
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},148]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x31",imm:148}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# flw f0, 156(x30)
data modify storage computer:cpu pc set value 4748
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},156]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:156}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# flw f17, 160(x29)
data modify storage computer:cpu pc set value 4752
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},160]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x29",imm:160}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f17 set from storage computer:alu result
# flw f16, 164(x28)
data modify storage computer:cpu pc set value 4756
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},164]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:164}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f16 set from storage computer:alu result
# flw f1, 144(x6)
data modify storage computer:cpu pc set value 4760
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x6",imm:144}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# flw f7, 168(x17)
data modify storage computer:cpu pc set value 4764
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},168]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x17",imm:168}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# flw f6, 172(x16)
data modify storage computer:cpu pc set value 4768
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},172]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x16",imm:172}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f4, 180(x13)
data modify storage computer:cpu pc set value 4772
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},180]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:180}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# flw f2, 188(x15)
data modify storage computer:cpu pc set value 4776
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},188]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:188}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmv.w.x f11, x0
data modify storage computer:cpu pc set value 4780
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
# lui x14, 12288
data modify storage computer:cpu x14 set value 12288
# flw f5, 176(x11)
data modify storage computer:cpu pc set value 4792
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},176]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:176}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# flw f3, 184(x14)
data modify storage computer:cpu pc set value 4796
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},184]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:184}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# add x12, x10, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x12"}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x10, 0
data modify storage computer:cpu x14 set from storage computer:cpu x10
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
data modify storage computer:cpu pc set value 4812
return 1
