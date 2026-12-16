# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

scoreboard objectives remove daycounter
scoreboard objectives remove dc_toggle
scoreboard objectives remove dc_style
scoreboard objectives remove dc_bed_toggle
scoreboard objectives remove dc_menu
scoreboard objectives remove dc_config
scoreboard objectives remove dc_color

tag @a remove dc_hidden
tag @a remove dc_temp
tag @a remove dc_bold
tag @a remove dc_sleep
tag @a remove dc_bed
tag @a remove dc_bed_temp
tag @a remove dc_can_sleep

data remove storage daycounter:data config
data remove storage daycounter:data menu
data remove storage daycounter:data symbol

tellraw @s [{"text":"Day Counter has been uninstalled. Remove or disable the datapack now, otherwise it keeps running.","color":"red"}]
tellraw @s [{"text":"To disable it, use the command","color":"red"}," ",{"text":"[/datapack disable ...]","color":"yellow","clickEvent":{"action":"suggest_command","value":"/datapack disable "},"click_event":{"action":"suggest_command","command":"/datapack disable "}}]
