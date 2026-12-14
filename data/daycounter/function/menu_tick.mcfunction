# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

scoreboard players enable @a dc_menu
execute as @a[scores={dc_menu=1..}] run function daycounter:menu_open
scoreboard players enable @a dc_config
execute as @a[scores={dc_config=1..}] run function daycounter:config/click
