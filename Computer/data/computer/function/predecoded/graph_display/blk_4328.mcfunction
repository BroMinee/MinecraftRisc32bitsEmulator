# 7 instructions, from pc 4328 to 4352
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lbu x5, 1(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# fcvt.s.w f14, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x15, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x5, -48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},-48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x5",imm:-48}
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x13, x14, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
# fmadd f15, f15, f13, f14
data modify storage computer:cpu pc set value 4348
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f13",c:"f14",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bgeu x10, x13, -24
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 4356
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4328
return 1
