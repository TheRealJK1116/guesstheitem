function zzz:guesstheitem/station/find_nearest

execute if score #selected operator matches 1 run kill @e[type=text_display,tag=score_bar,tag=station_1]
execute if score #selected operator matches 2 run kill @e[type=text_display,tag=score_bar,tag=station_2]
