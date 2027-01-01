
scoreboard objectives add Time dummy
bossbar add bromine:timer {"text":"Cookies"}
bossbar set bromine:timer players @a
bossbar set bromine:timer max 200
bossbar set bromine:timer value 0

bossbar set bromine:timer name {"color":"green","bold":true,"text":"Loading... "}

data remove storage timer:tps now
data modify storage timer:tps ticks set value []
scoreboard players set _tps_ticks Time 0
data modify storage timer:tps status set value {text:"measuring TPS...",color:"gray"}

tellraw @a {"text": "Hello World! (timer)"}