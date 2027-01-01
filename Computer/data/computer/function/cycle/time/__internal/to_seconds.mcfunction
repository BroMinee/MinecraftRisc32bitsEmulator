# Input: hh, mm, ss (two-digit strings), as macro arguments
# Output: computer:alu result = hh * 3600 + mm * 60 + ss
# A leading 1 is added (SNBT rejects "08"): h, m, s are 100 + the value
$data modify storage computer:time h set value 1$(hh)
$data modify storage computer:time m set value 1$(mm)
$data modify storage computer:time s set value 1$(ss)
data modify storage computer:alu result set compute default integer computer:cpu/time_seconds
