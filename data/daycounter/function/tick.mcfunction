# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

execute as @a unless score @s dc_color matches 1..16 run function daycounter:init
scoreboard players enable @a dc_toggle
scoreboard players enable @a dc_style
execute as @a[scores={dc_toggle=1..}] run function daycounter:toggle
execute as @a[scores={dc_style=1..}] run function daycounter:style

execute store result score $time daycounter run time query time
scoreboard players operation $day daycounter = $time daycounter
scoreboard players operation $day daycounter /= #ticks_per_day daycounter

tag @a[tag=dc_can_sleep] remove dc_can_sleep
execute if entity @a[tag=!dc_hidden,tag=dc_sleep] if function daycounter:can_sleep as @a[tag=dc_sleep] at @s if dimension minecraft:overworld run tag @s add dc_can_sleep

execute if entity @a[tag=!dc_hidden,scores={daycounter=3..4}] run function daycounter:clock

data modify storage daycounter:data symbol set value {text:""}
execute as @a[tag=!dc_hidden,tag=!dc_can_sleep] run function daycounter:color
data modify storage daycounter:data symbol set value {text:" ☽"}
execute as @a[tag=!dc_hidden,tag=dc_can_sleep] run function daycounter:color
