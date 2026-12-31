# 8 instructions, from pc 616 to 644
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# fdiv.s f15, f9, f10
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f9",b:"f10",c:"f10",rd:"f15"}
execute if score error stats matches 1.. run return 1
# lw x15, 240(x2)
data modify storage computer:cpu pc set value 620
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},240]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:240}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x13, x9, 1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":1073741824},"right":2},-2147483648]}]}
# lw x14, 116(x2)
data modify storage computer:cpu pc set value 628
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},116]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:116}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# add x15, x15, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x13"}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x9, x9, 2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},2]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x9",imm:2}
data modify storage computer:cpu x9 set from storage computer:alu result
# fsw f15, 0(x15)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:644,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:644,rest:1}
# blt x9, x14, -48
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 648
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 596
return 1
