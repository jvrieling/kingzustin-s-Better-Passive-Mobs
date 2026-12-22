data remove entity @s interaction
scoreboard players operation #hitbox_uid kbpm_rng = @s kbpm_uid
particle minecraft:glow_squid_ink ~ ~0.3 ~ 0.35 0.35 0.35 0.05 24 normal
execute as @e[type=minecraft:glow_squid,distance=..2] if score @s kbpm_uid = #hitbox_uid kbpm_rng at @s run function kbpm:entity_modifications/glow_squid_queue_shard