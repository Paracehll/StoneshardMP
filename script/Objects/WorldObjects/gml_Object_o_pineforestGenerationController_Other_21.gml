event_inherited();
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 7934, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7909, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7910, 0);
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 7911, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7921, 0);
scr_biome_content_gen(random_range(0.1, 0.2) * growSpawnMod, 1768, 0);

with (c_barrierTree)
{
    if (scr_chance_value(5))
    {
        repeat (irandom(2))
            instance_create_depth(x + irandom_range(0, 26), y + irandom_range(-5, 5) + 26, 0, choose(o_pennybunGrow, o_flyagaricGrow, o_stoolGrow, o_chanterelleGrow, o_morelGrow));
    }
}

with (c_oak)
{
    var _obj = 56;
    
    if (scr_chance_value(1))
        instance_create_depth(x + choose(-52, 52), y + choose(-26, 26), 0, _obj);
}

if (growSpawnMod > 1)
    scr_biome_content_gen(random_range(0.06, 0.12) * growSpawnMod, 8699, 0);

scr_biome_content_gen(random_range(5, 10), 2502, 0);
