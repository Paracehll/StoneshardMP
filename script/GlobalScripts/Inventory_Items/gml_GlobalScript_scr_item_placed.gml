function scr_item_placed()
{
    scr_campfire_pot_change();
    
    with (o_craftingMenu)
        event_user(3);
    
    scr_escapeButtonListRemove(id);
    
    with (o_trade_inventory)
    {
        item_check = other.id;
        event_user(2);
    }
    
    if (!equipped)
    {
        if (object_is(object_index, 1136))
        {
            scr_player_torch_sprite_update();
            
            if (object_index == o_inv_lantern_axonian)
                do_time_set();
            
            scr_torch_off(false, false);
            
            if (object_is(object_index, 2043))
                scr_lamp_attach_to_belt(false);
        }
        
        if (i_index_shift)
            scr_item_helm_toggle_visor(id, false);
    }
    else
    {
        if (object_is(object_index, 1136))
        {
            if (instance_exists(o_player))
            {
                if (scr_can_use_torch() && scr_instance_exists_in_list(3234, o_player.buffs))
                    scr_torch_on(false, false);
            }
            
            if (object_is(object_index, 2043))
                scr_lamp_attach_to_belt(false);
            
            scr_player_torch_sprite_update();
        }
        
        if (visorSwitch != "")
            scr_hintOneTime("visor");
    }
}
