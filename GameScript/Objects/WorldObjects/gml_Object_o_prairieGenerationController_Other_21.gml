event_inherited();
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7907, 0);
scr_biome_content_gen(random_range(0.3, 0.6) * growSpawnMod, 7915, 0);
scr_biome_content_gen(random_range(0.2, 0.6) * growSpawnMod, 7914, 0);
scr_biome_content_gen(random_range(0.2, 0.4) * growSpawnMod, 7913, 0);
instance_destroy(o_fleawortGrow);

if (growSpawnMod > 1)
    scr_biome_content_gen(random_range(0.06, 0.12) * growSpawnMod, 158, 0);

scr_biome_content_gen(random_range(5, 10), 2030, 0, false);
