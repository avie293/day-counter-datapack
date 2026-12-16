# Copyright (c) 2026 Avie - https://avie.cc/
# Avie Terms & Conditions 1.0 - do not reupload or redistribute

data modify storage daycounter:data config set value {bold:"false",text:"Normal",symbol:"",sleep:"Off",visibility:"Shown"}
execute if entity @s[tag=dc_bold] run data modify storage daycounter:data config merge value {bold:"true",text:"Bold"}
execute if entity @s[tag=dc_sleep] run data modify storage daycounter:data config merge value {symbol:" ☽",sleep:"On"}
execute if entity @s[tag=dc_hidden] run data modify storage daycounter:data config merge value {visibility:"Hidden"}

execute if score @s dc_color matches 1 run data modify storage daycounter:data config merge value {color:"white",name:"White"}
execute if score @s dc_color matches 2 run data modify storage daycounter:data config merge value {color:"yellow",name:"Yellow"}
execute if score @s dc_color matches 3 run data modify storage daycounter:data config merge value {color:"gold",name:"Gold"}
execute if score @s dc_color matches 4 run data modify storage daycounter:data config merge value {color:"red",name:"Red"}
execute if score @s dc_color matches 5 run data modify storage daycounter:data config merge value {color:"light_purple",name:"Pink"}
execute if score @s dc_color matches 6 run data modify storage daycounter:data config merge value {color:"blue",name:"Blue"}
execute if score @s dc_color matches 7 run data modify storage daycounter:data config merge value {color:"aqua",name:"Aqua"}
execute if score @s dc_color matches 8 run data modify storage daycounter:data config merge value {color:"green",name:"Green"}
execute if score @s dc_color matches 9 run data modify storage daycounter:data config merge value {color:"dark_green",name:"Dark Green"}
execute if score @s dc_color matches 10 run data modify storage daycounter:data config merge value {color:"dark_blue",name:"Dark Blue"}
execute if score @s dc_color matches 11 run data modify storage daycounter:data config merge value {color:"dark_aqua",name:"Dark Aqua"}
execute if score @s dc_color matches 12 run data modify storage daycounter:data config merge value {color:"dark_red",name:"Dark Red"}
execute if score @s dc_color matches 13 run data modify storage daycounter:data config merge value {color:"dark_purple",name:"Dark Purple"}
execute if score @s dc_color matches 14 run data modify storage daycounter:data config merge value {color:"gray",name:"Gray"}
execute if score @s dc_color matches 15 run data modify storage daycounter:data config merge value {color:"dark_gray",name:"Dark Gray"}
execute if score @s dc_color matches 16 run data modify storage daycounter:data config merge value {color:"black",name:"Black"}

execute if score @s daycounter matches 1 run data modify storage daycounter:data config.preview set value "DAY 12"
execute if score @s daycounter matches 2 run data modify storage daycounter:data config.preview set value "12"
execute if score @s daycounter matches 3 run data modify storage daycounter:data config.preview set value "12 | 14:30"
execute if score @s daycounter matches 4 run data modify storage daycounter:data config.preview set value "DAY 12 | 14:30"

function daycounter:config/show with storage daycounter:data config
