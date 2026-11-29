# Only players can be assigned a station.
execute unless entity @s[type=player] run return fail

# Already assigned? Make sure the claim is still valid before reusing it.
execute if score @s station_id matches 1.. run function zzz:guesstheitem/game/validate_assignment
execute if score @s station_id matches 1.. run return 0

# Claim the nearest free station.
execute unless entity @n[type=item_display,tag=guesstheitem,tag=!occupied,scores={station_id=1..},distance=..64] run return run tellraw @s [{text:"No free item display nearby. Set one up with ",color:red},{text:"/function guesstheitem:summon/item_display",color:aqua},{text:" first.",color:red}]

execute store result score @s station_id run scoreboard players get @n[type=item_display,tag=guesstheitem,tag=!occupied,scores={station_id=1..},distance=..64] station_id
tag @n[type=item_display,tag=guesstheitem,tag=!occupied,scores={station_id=1..},distance=..64] add occupied
