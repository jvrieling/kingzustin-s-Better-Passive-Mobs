scoreboard players operation #tmp kbpm_rng = @s kbpm_digest_t
scoreboard players operation #tmp kbpm_rng %= #40 kbpm_rng
execute if score #tmp kbpm_rng matches 0 run particle minecraft:dust{color:[1.0,0.84,0.0],scale:1.0} ~ ~0.4 ~ 0.35 0.35 0.35 0 4 normal
