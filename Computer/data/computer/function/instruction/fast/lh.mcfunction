# lh from pre-decoded code: reads the word of the RAM cell directly and extracts the half-word
# (sign-extended) when the cell holds an int value, otherwise falls back to instruction/lh
# Input:  computer:cpu _mem_addr
# Output: computer:alu result
data modify storage computer:cpu _mem_word_addr set compute default integer computer:memory/fast_word_addr
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_aligned with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/lh
scoreboard players add read stats 1
data modify storage computer:alu result set compute default integer computer:memory/fast_lh
