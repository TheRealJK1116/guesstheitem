execute unless entity @e[type=item_display,tag=guesstheitem,scores={station_id=1}] run return run function zzz:guesstheitem/station/summon {id:1}
execute unless entity @e[type=item_display,tag=guesstheitem,scores={station_id=2}] run return run function zzz:guesstheitem/station/summon {id:2}

tellraw @s [{text:"Both stations already exist. Delete one with ",color:red},{text:"/function guesstheitem:delete/item_display",color:aqua},{text:" first.",color:red}]
