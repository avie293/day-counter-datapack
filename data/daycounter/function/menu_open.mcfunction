# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

scoreboard players set @s dc_menu 0
data modify storage daycounter:data menu set value {visibility:"Shown"}
execute if entity @s[tag=dc_hidden] run data modify storage daycounter:data menu.visibility set value "Hidden"
function daycounter:menu_dialog with storage daycounter:data menu
