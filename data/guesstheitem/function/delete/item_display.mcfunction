execute unless entity @n[type=item_display,tag=guesstheitem,scores={station_id=1..},distance=..64] run return run tellraw @s [{text:"No station found nearby.",color:red}]

function zzz:guesstheitem/station/find_nearest

execute if score #selected operator matches 1 run function zzz:guesstheitem/station/delete {id:1}
execute if score #selected operator matches 2 run function zzz:guesstheitem/station/delete {id:2}
