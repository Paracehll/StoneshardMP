if (is_execute == 0)
{
    if (instance_exists(o_inv_oil))
    {
        scr_allturn();
        scr_delete_item(5084, true);
        
        with (o_player)
        {
            scr_guiAnimation(13907);
            scr_random_speech("bodiesNoTorch", 100, 5376, true);
        }
        
        Fire_Resistance = 0;
        is_execute = 1;
        diss = 400;
    }
    else
    {
        scr_random_speech("bodiesNoOil", 100, 5376, true);
    }
}
else if (is_execute == 1)
{
    var _activeTorch = scr_player_torch_count(1136);
    var _staff = -4;
    
    with (o_weapon_slot_parent)
    {
        if (children > 0)
        {
            with (children)
            {
                if (equipped)
                {
                    if (ds_map_find_value(data, "Name") == "Pyromancer Staff")
                    {
                        _staff = id;
                        break;
                    }
                }
            }
        }
    }
    
    if (_activeTorch || _staff)
        event_user(3);
    else
        scr_random_speech("bodiesNoTorch", 100, 5376, true);
}
