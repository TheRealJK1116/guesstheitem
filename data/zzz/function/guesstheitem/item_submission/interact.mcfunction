$execute on target unless entity @s[scores={station_id=$(id)}] run return run tellraw @s [{text:"You are not playing at this station.",color:red}]

execute on target if items entity @s weapon.mainhand #guesstheitem:texture_duplicate run return run function zzz:guesstheitem/item_submission/texture_duplicate
execute on target unless items entity @s weapon.mainhand #guesstheitem:all_items run return run function zzz:guesstheitem/item_submission/unsupported_item

$data modify storage guesstheitem:temp all.item_id set from entity @e[type=item_display,tag=guesstheitem,tag=station_$(id),limit=1] item.id
execute on target store success storage guesstheitem:temp all.success byte 1 run data modify storage guesstheitem:temp all.item_id set from entity @s SelectedItem.id

$execute if data storage guesstheitem:temp all{success:true} on target run function zzz:guesstheitem/item_submission/submit/incorrect {id:$(id)}
$execute if data storage guesstheitem:temp all{success:false} on target run function zzz:guesstheitem/item_submission/submit/correct {id:$(id)}

data remove storage guesstheitem:temp all
