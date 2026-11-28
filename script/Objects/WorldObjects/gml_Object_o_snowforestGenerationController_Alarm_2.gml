random_set_seed(scr_globaltile_get("seed"));
scr_tileclear();
scr_tile_gen(18, 100, 5, 199);
placelist = __dsDebuggerListCreate();

for (i = -3; i < ((room_width / 26) + 2); i++)
{
    for (j = -3; j < ((room_height / 26) + 2); j++)
    {
        if (i > 10 && j > 10 && i < ((room_width / 26) - 10) && j < ((room_height / 26) - 10))
            ds_list_add(placelist, i * 26, j * 26);
    }
}

event_user(10);
scr_biome_connect_check();
dominate_biomes_list = __dsDebuggerListDestroy(dominate_biomes_list);

if (fillSurfaceBirds)
{
    with (o_oaklog_0)
    {
        repeat (irandom(2))
            instance_create_depth(x + irandom(choose(26, 0, -26)), y + irandom(choose(26, 0, -26)), 0, o_jay);
    }
}

event_user(15);
