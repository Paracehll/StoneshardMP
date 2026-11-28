random_set_seed(scr_globaltile_get("seed"));
scr_tileclear();
scr_graves_generation();
scr_tile_gen(9, 100, 5, 199);
event_user(10);
event_user(15);
ds_list_add(dominate_biomes_list, 38, 34, 36);
scr_biome_connect_check();
dominate_biomes_list = __dsDebuggerListDestroy(dominate_biomes_list);

if (fillSurfaceBirds)
{
    with (o_oaklog_0)
    {
        repeat (irandom(2))
            instance_create_depth(x + irandom(choose(26, 0, -26)), y + irandom(choose(26, 0, -26)), 0, choose(o_jay, o_thrush, o_wren, o_tit));
    }
}

randomize();
