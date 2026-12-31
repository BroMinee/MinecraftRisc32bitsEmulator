# 16 instructions, from pc 6284 to 6344
execute unless score _n_cycles Time matches 16.. run return fail
scoreboard players remove _n_cycles Time 16
scoreboard players add cycle stats 16
scoreboard players add pc_predecoded_hit alu 16
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1412(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1412]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1412}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6288,next:6292,rd:"f14",rest:14}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f15, 1408(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1408]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1408}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6296,next:6300,rd:"f15",rest:12}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# lui x15, -858992640
data modify storage computer:cpu x15 set value -858992640
# addi x15, x15, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:-819}
data modify storage computer:cpu x15 set from storage computer:alu result
# fmadd f10, f10, f14, f15
data modify storage computer:cpu pc set value 6308
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f10",b:"f14",c:"f15",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# fcvt.wu.s x14, f10
data modify storage computer:cpu pc set value 6312
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
function computer:instruction/fcvt.wu.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# mulhu x10, x14, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mulhu
data modify storage computer:cpu x10 set from storage computer:alu result
# srli x8, x10, 3
data modify storage computer:cpu x8 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":8},"right":536870912}
# slli x15, x8, 2
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":536870912},"right":2},-2147483648]}]}
# add x15, x15, x8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x8"}
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x15, x15, 1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},"right":2},-2147483648]}]}
# addi x10, x8, 0
data modify storage computer:cpu x10 set from storage computer:cpu x8
# sub x8, x14, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x14",b:"x15"}
data modify storage computer:cpu x8 set from storage computer:alu result
# jal x1, 2924
data modify storage computer:cpu x1 set value 6348
data modify storage computer:cpu pc set value 9268
return 1
