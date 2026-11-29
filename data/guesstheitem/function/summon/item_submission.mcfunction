execute unless entity @n[type=item_display,tag=guesstheitem,scores={station_id=1..},distance=..64] run return run tellraw @s [{text:"No station found nearby. Summon an item display first with ",color:red},{text:"/function guesstheitem:summon/item_display",color:aqua},{text:".",color:red}]

function zzz:guesstheitem/station/find_nearest

execute if score #selected operator matches 1 run kill @e[tag=submit,tag=station_1]
execute if score #selected operator matches 2 run kill @e[tag=submit,tag=station_2]

execute summon text_display run data merge entity @s {text:{sprite:"widget/slot_frame",atlas:gui},background:0,transformation:{scale:[25,25,0],translation:[-0.625,-3.75,0]},Tags:[submit,new_submit_frame]}
execute as @e[type=text_display,tag=new_submit_frame] at @s run summon interaction ^ ^-2.5 ^-2 {width:5,height:5,Tags:[submit,new_submit_hitbox],response:true}

execute if score #selected operator matches 1 run tag @e[tag=new_submit_frame] add station_1
execute if score #selected operator matches 1 run tag @e[tag=new_submit_hitbox] add station_1
execute if score #selected operator matches 2 run tag @e[tag=new_submit_frame] add station_2
execute if score #selected operator matches 2 run tag @e[tag=new_submit_hitbox] add station_2

tag @e[tag=new_submit_frame] remove new_submit_frame
tag @e[tag=new_submit_hitbox] remove new_submit_hitbox
