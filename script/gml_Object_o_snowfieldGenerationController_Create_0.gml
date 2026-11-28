event_inherited();
final_generation = true;
pattern = 0;
random_set_seed(scr_globaltile_get("seed"));
scr_camp_generation();
scr_tileclear();
scr_watergen(pattern);
scr_tile_gen(18, 100, 5, 199);
var xx = room_width / 2;
var yy = room_height / 2;
var height = room_height / 26;
var width = room_width / 26;
placelist = __dsDebuggerListCreate();

for (i = -3; i < ((room_width / 26) + 2); i++)
{
    for (j = -3; j < ((room_height / 26) + 2); j++)
    {
        if (i < 1 || j < 1 || i > ((room_width / 26) - 3) || j > ((room_height / 26) - 3))
            continue;
        
        if (i > 10 && j > 10 && i < ((room_width / 26) - 10) && j < ((room_height / 26) - 10))
            ds_list_add(placelist, i * 26, j * 26);
    }
}

event_user(10);
ds_list_add(dominate_biomes_list, 38, 36);
scr_biome_connect_check();
alarm[2] = 1;
event_user(15);
shift = 0;
