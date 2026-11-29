# Keep the existing claim only if the station still exists, is occupied,
# and no other player is claiming it as well.
scoreboard players set #claim operator 0
$execute as @a[scores={station_id=$(id)}] run scoreboard players add #claim operator 1
$execute if entity @e[type=item_display,tag=guesstheitem,tag=station_$(id),tag=occupied] if score #claim operator matches ..1 run return 0

# Otherwise drop the stale claim so the player can take a free station.
scoreboard players reset @s station_id
