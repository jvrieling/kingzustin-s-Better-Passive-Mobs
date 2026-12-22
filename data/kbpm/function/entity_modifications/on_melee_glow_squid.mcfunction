# Grants Glowing and starts a 100-tick (5s) glow-particle emitter on the player
effect give @s minecraft:glowing 5 0 true
scoreboard players set @s kbpm_glow_fx 100
advancement revoke @s only kbpm:melee_hit_glow_squid