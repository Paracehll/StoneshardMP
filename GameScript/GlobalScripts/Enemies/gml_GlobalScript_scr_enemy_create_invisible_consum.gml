function scr_enemy_create_invisible_consum(arg0, arg1, arg2)
{
    if (global.floor_counter > 0)
    {
        if (scr_globaltile_dungeon_get("dungeon_modification") == "supplies")
        {
            if (arg0 == 6186 || arg0 == 6185 || arg0 == 6187)
            {
                arg1 += (50 * scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, 1));
                arg2 += irandom_range(0, 1);
            }
        }
    }
    
    if (scr_chance_value(arg1))
    {
        with (instance_create_depth(x, y, 0, arg0))
        {
            charge = arg2;
            owner = other.id;
            ds_list_add(other.consum_list, id);
        }
    }
}
