# 10 instructions, from pc 292 to 328
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# fcvt.s.w f14, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f14 set from storage computer:alu result
# slli x9, x8, 16
data modify storage computer:cpu x9 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":32768},"right":2},-2147483648]}]}
# srli x9, x9, 16
data modify storage computer:cpu x9 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":65536},"right":65536}
# fmadd f14, f14, f21, f20
data modify storage computer:cpu pc set value 304
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f21
data modify storage computer:cpu rs3_val set from storage computer:cpu f20
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fsub.s f15, f14, f19
data modify storage computer:cpu pc set value 308
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f19
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f13, f15, f15, f9
data modify storage computer:cpu pc set value 312
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
data modify storage computer:cpu rs3_val set from storage computer:cpu f9
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fadd.s f15, f15, f13
data modify storage computer:cpu pc set value 316
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f15, f15, f13
data modify storage computer:cpu pc set value 320
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x15, f15, f18
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f18
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, -104
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 332
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 224
return 1
