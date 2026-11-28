function scr_wound_drop()
{
    if (is_player(target))
    {
        var drop = false;
        
        if (!scr_is_weapon_type_shooting())
        {
            with (o_weapon_slot_parent)
            {
                if (children > 0)
                {
                    with (children)
                    {
                        if (hands == 2)
                        {
                            if (!ds_map_find_value(data, "is_cursed"))
                            {
                                drop = true;
                                forced_drop = true;
                                event_user(15);
                            }
                        }
                    }
                }
            }
        }
        
        if (!drop)
        {
            with (slot)
            {
                if (children > 0)
                {
                    with (children)
                    {
                        if (!ds_map_find_value(data, "is_cursed"))
                        {
                            forced_drop = true;
                            event_user(15);
                        }
                    }
                }
            }
        }
    }
}
