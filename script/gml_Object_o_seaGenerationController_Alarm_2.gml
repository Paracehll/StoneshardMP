random_set_seed(scr_globaltile_get("seed"));
scr_tileclear();
event_user(15);
var height = room_height div 26;
var width = room_width div 26;

for (var i = 0; i < width; i++)
{
    for (var j = 0; j < height; j++)
        instance_create_depth(i * 26, j * 26, 0, o_water_sea_deep);
}

randomize();
dominate_biomes_list = __dsDebuggerListDestroy(dominate_biomes_list);
