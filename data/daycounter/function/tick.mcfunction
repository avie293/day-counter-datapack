# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

scoreboard players enable @a dc_toggle
scoreboard players enable @a dc_style
execute as @a[scores={dc_toggle=1..}] run function daycounter:toggle
execute as @a[scores={dc_style=1..}] run function daycounter:style

execute store result score $time daycounter run time query time
scoreboard players operation $day daycounter = $time daycounter
scoreboard players operation $day daycounter /= #ticks_per_day daycounter
execute if entity @a[tag=!dc_hidden,scores={daycounter=3..4}] run function daycounter:clock

# 1 or no score: DAY 12, 2: 12, 3: 12 | 14:30, 4: DAY 12 | 14:30
execute as @a[tag=!dc_hidden] unless score @s daycounter matches 2..4 run title @s actionbar [{"text":"DAY ","color":"white"},{"score":{"name":"$day","objective":"daycounter"}}]
title @a[tag=!dc_hidden,scores={daycounter=2}] actionbar {"score":{"name":"$day","objective":"daycounter"},"color":"white"}
title @a[tag=!dc_hidden,scores={daycounter=3}] actionbar [{"score":{"name":"$day","objective":"daycounter"},"color":"white"}," | ",{"score":{"name":"$hour_tens","objective":"daycounter"}},{"score":{"name":"$hour","objective":"daycounter"}},":",{"score":{"name":"$minute_tens","objective":"daycounter"}},{"score":{"name":"$minute","objective":"daycounter"}}]
title @a[tag=!dc_hidden,scores={daycounter=4}] actionbar [{"text":"DAY ","color":"white"},{"score":{"name":"$day","objective":"daycounter"}}," | ",{"score":{"name":"$hour_tens","objective":"daycounter"}},{"score":{"name":"$hour","objective":"daycounter"}},":",{"score":{"name":"$minute_tens","objective":"daycounter"}},{"score":{"name":"$minute","objective":"daycounter"}}]
