# public int readHalf(int addr)
# Input:  computer:cpu _mem_addr
# Output: computer:alu result (unsigned 16-bit, 0-65535)

scoreboard players add read stats 1
# Compute word-aligned address, byte offset, shift, read word
function computer:memory/__internal/compute_addr

# If the cell holds only float_value (FSW), rebuild the int bits.
function computer:memory/__internal/maybe_materialize with storage computer:cpu

# result = maskLowBits(shrU(_mem_word, _mem_shift), 16)
##!execute store result storage computer:alu result int 1 run compute-java shr_u computer:cpu _mem_word computer:cpu _mem_shift
##!data modify storage computer:alu b set value 65535
##!execute store result storage computer:alu result int 1 run compute-java and computer:alu result computer:alu b
##!return 0
data modify storage computer:alu a set from storage computer:cpu _mem_word
data modify storage computer:alu shift set from storage computer:cpu _mem_shift
function computer:alu/int/shr_u
data modify storage computer:alu a set from storage computer:alu result
data modify storage computer:alu bits set value 16
function computer:alu/int/mask_low_bits
