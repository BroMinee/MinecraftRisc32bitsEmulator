# Real time of day in seconds (0-86399), read from the timestamp of the time command block (see cycle/time/setup)
# Output: computer:alu result (0 if the command block has not run yet)
data modify storage computer:alu result set value 0
data remove storage computer:time hhmmss
data modify storage computer:time hhmmss set string block 17 -1 27 LastOutput.text 1 9
execute unless data storage computer:time hhmmss run return 0
data modify storage computer:time hh set string storage computer:time hhmmss 0 2
data modify storage computer:time mm set string storage computer:time hhmmss 3 5
data modify storage computer:time ss set string storage computer:time hhmmss 6 8
function computer:cycle/time/__internal/to_seconds with storage computer:time
