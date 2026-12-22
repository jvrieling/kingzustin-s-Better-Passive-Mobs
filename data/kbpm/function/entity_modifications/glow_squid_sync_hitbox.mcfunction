scoreboard players operation #hitbox_uid kbpm_rng = @s kbpm_uid

# Kill orphan/unpaired hitboxes if no matching squid is within 2 blocks
execute unless entity @e[type=minecraft:glow_squid,distance=..2,limit=1] run kill @s
scoreboard players set #matched kbpm_rng 0
execute as @e[type=minecraft:glow_squid,distance=..2] if score @s kbpm_uid = #hitbox_uid kbpm_rng run scoreboard players set #matched kbpm_rng 1
execute if score #matched kbpm_rng matches 0 run kill @s

# Teleport strictly to the squid with the matching kbpm_uid (if still alive)
execute as @e[type=minecraft:glow_squid,distance=..2] if score @s kbpm_uid = #hitbox_uid kbpm_rng at @s run tp @e[type=minecraft:interaction,tag=kbpm_squid_feed,distance=..2,limit=1] ~ ~-0.1 ~