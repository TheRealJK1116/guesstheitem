execute unless entity @n[type=item_display,tag=guesstheitem,scores={station_id=1..},distance=..64] run return run tellraw @s [{text:"No station found nearby.",color:red}]

execute store result storage guesstheitem:temp args.id int 1 run scoreboard players get @n[type=item_display,tag=guesstheitem,scores={station_id=1..},distance=..64] station_id

function zzz:guesstheitem/debug/random_item with storage guesstheitem:temp args
