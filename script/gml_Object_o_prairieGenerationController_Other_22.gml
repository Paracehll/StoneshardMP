event_inherited();

if (fillSurfaceBirds)
{
    scr_biome_content_gen(random_range(0.3, 0.6), 106, 0);
    scr_biome_content_gen(random_range(0.3, 0.6), 1714, 0);
    
    with (o_oaklog_0)
    {
        repeat (irandom(2))
            scr_enemy_create(x + irandom(choose(26, 0, -26)), y + irandom(choose(26, 0, -26)), 0, choose(7871, 708, 3447, 1714));
    }
    
    with (o_coast_marker)
        event_user(1);
}

with (c_barrierTree)
{
    if (scr_chance_value(8))
    {
        repeat (irandom(2))
            scr_enemy_create(x + irandom(choose(26, 0, -26)), y + irandom(choose(26, 0, -26)), choose(106, 1714));
    }
}
