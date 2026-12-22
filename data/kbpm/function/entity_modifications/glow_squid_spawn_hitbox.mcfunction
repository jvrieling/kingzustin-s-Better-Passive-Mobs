tag @s add kbpm_has_hitbox
scoreboard players add #next_uid kbpm_rng 1
scoreboard players operation @s kbpm_uid = #next_uid kbpm_rng
summon minecraft:interaction ~ ~ ~ {width:0.05f,height:0.05f,responsive:1b,Tags:["kbpm_squid_feed"]}
execute store result score @e[type=minecraft:interaction,tag=kbpm_squid_feed,distance=..0.5,sort=nearest,limit=1] kbpm_uid run scoreboard players get @s kbpm_uid