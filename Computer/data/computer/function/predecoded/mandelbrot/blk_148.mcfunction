# 19 instructions, from pc 148 to 220
execute unless score _n_cycles Time matches 19.. run return fail
scoreboard players remove _n_cycles Time 19
scoreboard players add cycle stats 19
scoreboard players add pc_predecoded_hit alu 19
# fcvt.s.w f26, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f26 set from storage computer:alu result
# flw f15, -1796(x25)
data modify storage computer:cpu pc set value 152
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value -1796
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f19, -1792(x24)
data modify storage computer:cpu pc set value 156
data modify storage computer:alu a set from storage computer:cpu x24
data modify storage computer:alu b set value -1792
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# slli x19, x20, 16
data modify storage computer:cpu x19 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":32768},"right":2},-2147483648]}]}
# fmadd f26, f26, f25, f15
data modify storage computer:cpu pc set value 164
data modify storage computer:cpu rs1_val set from storage computer:cpu f26
data modify storage computer:cpu rs2_val set from storage computer:cpu f25
data modify storage computer:cpu rs3_val set from storage computer:cpu f15
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f26 set from storage computer:alu result
# srli x19, x19, 16
data modify storage computer:cpu x19 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},"right":65536},"right":65536}
# addi x18, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# sub x18, x18, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/sub
data modify storage computer:cpu x18 set from storage computer:alu result
# slli x18, x18, 16
data modify storage computer:cpu x18 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":32768},"right":2},-2147483648]}]}
# fmul.s f18, f26, f19
data modify storage computer:cpu pc set value 184
data modify storage computer:cpu rs1_val set from storage computer:cpu f26
data modify storage computer:cpu rs2_val set from storage computer:cpu f19
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# fmul.s f9, f26, f26
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu rs1_val set from storage computer:cpu f26
data modify storage computer:cpu rs2_val set from storage computer:cpu f26
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# flw f21, -1800(x22)
data modify storage computer:cpu pc set value 196
data modify storage computer:alu a set from storage computer:cpu x22
data modify storage computer:alu b set value -1800
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# flw f20, -1788(x15)
data modify storage computer:cpu pc set value 200
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1788
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# fmul.s f18, f18, f26
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu rs1_val set from storage computer:cpu f18
data modify storage computer:cpu rs2_val set from storage computer:cpu f26
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f24, -1776(x21)
data modify storage computer:cpu pc set value 208
data modify storage computer:alu a set from storage computer:cpu x21
data modify storage computer:alu b set value -1776
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
# srli x18, x18, 16
data modify storage computer:cpu x18 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":65536},"right":65536}
# addi x8, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# jal x0, 72
data modify storage computer:cpu pc set value 292
return 1
