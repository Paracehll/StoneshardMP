event_inherited();

if (fillSurfaceBirds)
{
    scr_biome_content_gen(random_range(0.2, 0.5) * 3, 7871, 0);
    scr_biome_content_gen(random_range(0.2, 0.5) * 3, 3413, 0);
    scr_biome_content_gen(random_range(0.2, 0.5) * 3, 3259, 0);
    scr_biome_content_gen(random_range(0.2, 0.5) * 3, 1714, 0);
    scr_biome_content_gen(random_range(0.2, 0.5) * 3, 708, 0);
    scr_biome_content_gen(random_range(0.2, 0.5) * 3, 2579, 0);
    
    with (o_oaklog_0)
    {
        repeat (irandom(2))
            scr_enemy_create(x + irandom(choose(26, 0, -26)), y + irandom(choose(26, 0, -26)), choose(7871, 708, 3447, 1714));
    }
    
    with (o_coast_marker)
        event_user(1);
}

if (scr_chance_value(50))
    scr_nature_snake_spawn(irandom_range(2, 4));
