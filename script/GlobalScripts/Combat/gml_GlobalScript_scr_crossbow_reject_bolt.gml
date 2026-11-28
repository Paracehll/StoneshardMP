function scr_crossbow_reject_bolt()
{
    var _asset = -4;
    
    with (o_inv_weapon_slot)
    {
        with (children)
        {
            if (haveAmmunitionSlot)
            {
                var _bolt = scr_inv_atr("bolt");
                
                if (!__is_undefined(_bolt))
                {
                    scr_inv_atr_set("bolt", "");
                    _asset = __asset_get_index(_bolt);
                    break;
                }
            }
        }
    }
    
    if (_asset)
    {
        with (o_player)
        {
            scr_guiAnimation(97, 1, 1, false);
            scr_audio_play_at(970);
        }
        
        with (scr_guiCreateInteractive(global.guiBaseContainerVisible, _asset))
        {
            owner = o_inventory.id;
            stack = 1;
            event_user(2);
            event_perform(ev_alarm, 0);
            var _check_inventory = true;
            
            if (instance_exists(o_container_quiver))
                _check_inventory = false;
            
            if (!scr_inventory_stack(o_inventory.id, id, true, _check_inventory, true))
                event_user(15);
        }
        
        scr_allturn();
    }
}
