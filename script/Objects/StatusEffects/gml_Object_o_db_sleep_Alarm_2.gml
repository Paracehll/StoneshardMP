event_inherited();
event_user(5);

with (target)
{
    var _is_player = is_player();
    other.target_hp = HP;
    
    if (_is_player)
    {
        with (o_db_crowbar)
            event_user(6);
        
        if (global.inv_select)
        {
            with (o_inv_slot)
            {
                if (select)
                {
                    forced_drop = true;
                    event_user(15);
                }
            }
            
            global.inv_select = false;
        }
    }
    
    ds_map_add(other.data, "VSN", -VSN);
    ds_map_add(other.data, "MP_Restoration", 50);
    ds_map_add(other.data, "EVS", -125);
    ds_map_add(other.data, "CTA", -CTA);
    ds_map_add(other.data, "PRR", -PRR);
    ds_map_add(other.data, "Block_Recovery", -100);
    ds_map_add(other.data, "Fatigue_Gain", 100);
    ds_map_add(other.data, "Fatigue_Change", -0.025);
}
