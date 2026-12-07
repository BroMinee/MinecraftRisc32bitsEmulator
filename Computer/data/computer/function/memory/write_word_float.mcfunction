# public void writeWordFloat(int addr, float float_value)
# Input:  computer:cpu _mem_addr, computer:cpu _mem_float_val (float)
# Output: None
# Update: RAM at _mem_addr
# Only float_value is written. A later LW/LH/LB/SB/SH rebuilds the int bits via maybe_materialize.
# FSW on MMIO is unsupported (no int bits available on this path).

scoreboard players add write stats 1

# Compute _mem_word_addr. No read, no materialization needed.
data modify storage computer:cpu _mem_word_addr set compute default integer computer:memory/word_addr

# Write float_value to RAM and drop any stale value.
function computer:memory/__internal/write_word_float with storage computer:cpu
