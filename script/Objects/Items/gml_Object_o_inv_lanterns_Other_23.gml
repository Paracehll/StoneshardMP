event_inherited();

if (ds_map_find_value(data, "isAttached"))
{
    scr_torch_off();
    scr_lamp_attach_to_belt(false);
}
else
{
    var _id = id;
    
    with (o_inv_lanterns)
    {
        if (id != _id && ds_map_find_value(data, "isAttached"))
        {
            scr_torch_off();
            scr_lamp_attach_to_belt(false);
            break;
        }
    }
    
    scr_lamp_attach_to_belt(true);
    
    if (scr_instance_exists_in_list(3234, o_player.buffs))
        scr_torch_on();
}

scr_allturn();
