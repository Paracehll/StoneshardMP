switch (sprite_index)
{
    case s_torch_handler:
        with (o_inventory)
        {
            if (!active)
                event_user(0);
        }
        
        scr_use_consum_skill(id, 2914, false);
        break;
    
    case s_torch:
    case s_torch_lit:
        var _is_execute = is_lock;
        var _is_fire = sprite_index == s_torch_lit;
        var _durability = is_execute;
        var _skip_turn = false;
        scr_torch_stuff_next_state_prepare(id, 16426, "pickTorch", false);
        event_user(11);
        
        with (scr_inventory_add_item(1711, 4748, -4, false, -4, false, false, false))
        {
            scr_inv_atr_set("is_execute", _is_execute);
            scr_inv_atr_set("is_fire", _is_fire);
            event_perform(ev_alarm, 0);
            scr_inv_atr_set("Duration", _durability, true);
            
            if (!scr_torch_try_to_equip(id))
            {
                _skip_turn = true;
                
                if (scr_inventory_try_add() != -4)
                    scr_torch_off(false, false);
            }
        }
        
        if (_skip_turn)
            scr_allturn();
        
        break;
}
