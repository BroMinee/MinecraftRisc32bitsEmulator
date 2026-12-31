# Write rs2_val to the screen pixel at _mem_addr (aligned, in the screen range), as memory/write_word does
# Input:  computer:cpu _mem_addr, computer:cpu rs2_val
# Output: None
# Update: screen pixel entity, computer:cpu _mem_word_addr, computer:cpu _mem_word
scoreboard players add write stats 1
data modify storage computer:cpu _mem_word_addr set from storage computer:cpu _mem_addr
data modify storage computer:cpu _mem_word set from storage computer:cpu rs2_val
function computer:screen/__internal/write_pixel with storage computer:cpu
