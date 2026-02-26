$execute store result score #temp veg store success score #success veg run data get entity @s $(path).components."minecraft:custom_data".Alive
execute if score #success veg matches 0 run return 0
scoreboard players remove #temp veg 1
execute if score #temp veg matches ..0 run scoreboard players set #temp veg 0
$data modify storage veg:macro slot set value $(slot)
execute store result storage veg:macro Alive int 1 run scoreboard players get #temp veg
function veg:fish/tick_inv2 with storage veg:macro

$execute if score #temp veg matches 0 run item modify entity @s $(slot) {function:"set_components", components:{lore:["Dead"], enchantment_glint_override:false}}
$execute if score #temp veg matches 1.. run item modify entity @s $(slot) {function:"set_components", components:{lore:["Alive"], enchantment_glint_override:true}}