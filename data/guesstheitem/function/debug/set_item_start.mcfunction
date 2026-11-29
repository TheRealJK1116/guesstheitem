# When run from a command block or the console, act on the nearest player.
execute unless entity @s[type=player] as @p[distance=..64] at @s run function guesstheitem:debug/set_item_start
execute unless entity @s[type=player] run return fail

execute unless items entity @s weapon.mainhand * run return run tellraw @s [{player:blockerlocker},{text:" > Hold an item in your mainhand!",color:yellow}]
execute unless entity @n[type=item_display,tag=guesstheitem,scores={station_id=1..},distance=..64] run return run tellraw @s [{text:"No station found nearby.",color:red}]

execute store result storage guesstheitem:temp args.id int 1 run scoreboard players get @n[type=item_display,tag=guesstheitem,scores={station_id=1..},distance=..64] station_id

function zzz:guesstheitem/debug/set_item_start with storage guesstheitem:temp args
