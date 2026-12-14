# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

execute as @a unless score @s dc_color matches 1..8 run function daycounter:init
scoreboard players enable @a dc_toggle
scoreboard players enable @a dc_style
execute as @a[scores={dc_toggle=1..}] run function daycounter:toggle
execute as @a[scores={dc_style=1..}] run function daycounter:style

execute store result score $time daycounter run time query time
scoreboard players operation $day daycounter = $time daycounter
scoreboard players operation $day daycounter /= #ticks_per_day daycounter
execute if entity @a[tag=!dc_hidden,scores={daycounter=3..4}] run function daycounter:clock

# Macros cache 8 variants, so there are 8 colors and the color is the only argument
execute as @a[tag=!dc_hidden,scores={dc_color=1}] run function daycounter:show {color:"white"}
execute as @a[tag=!dc_hidden,scores={dc_color=2}] run function daycounter:show {color:"yellow"}
execute as @a[tag=!dc_hidden,scores={dc_color=3}] run function daycounter:show {color:"gold"}
execute as @a[tag=!dc_hidden,scores={dc_color=4}] run function daycounter:show {color:"red"}
execute as @a[tag=!dc_hidden,scores={dc_color=5}] run function daycounter:show {color:"light_purple"}
execute as @a[tag=!dc_hidden,scores={dc_color=6}] run function daycounter:show {color:"blue"}
execute as @a[tag=!dc_hidden,scores={dc_color=7}] run function daycounter:show {color:"aqua"}
execute as @a[tag=!dc_hidden,scores={dc_color=8}] run function daycounter:show {color:"green"}
