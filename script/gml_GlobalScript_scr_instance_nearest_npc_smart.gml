function scr_instance_nearest_npc_smart(arg0 = undefined)
{
    with (o_NPC)
    {
        if (!is_simple && state != "KO")
        {
            if (__is_undefined(arg0) || scr_tile_distance(5376, id) <= arg0)
            {
                if (scr_enemy_vision_check(5376))
                    return id;
            }
        }
    }
    
    return -4;
}
