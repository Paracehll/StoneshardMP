event_inherited();
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7907, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7908, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7909, 0);
scr_biome_content_gen(random_range(0.2, 0.8) * growSpawnMod, 7910, 0);
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 7911, 0);
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 7913, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7920, 0);
scr_biome_content_gen(random_range(0.4, 0.8) * growSpawnMod, 7918, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7919, 0);
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 7922, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 4283, 0);
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 891, 0);
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 472, 0);

with (c_oak)
{
    var _obj = 56;
    
    if (scr_chance_value(2))
        instance_create_depth(x + choose(-52, 52), y + choose(-26, 26), 0, _obj);
}

if (growSpawnMod > 1)
    scr_biome_content_gen(random_range(0.06, 0.12) * growSpawnMod, 794, 0);

scr_biome_content_gen(random_range(5, 10), 2502, 0, false);
