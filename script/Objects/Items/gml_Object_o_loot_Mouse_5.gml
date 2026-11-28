if (!in_focus)
    exit;

if (visible || isGround != 1)
{
    if (instance_exists(o_player))
    {
        if (!ds_list_empty(o_player.lock_turn) || !ds_list_empty(o_player.lock_items))
            exit;
    }
    
    if (!instance_exists(o_buffer_target_counter))
    {
        instance_create_depth(x, y, 0, o_buffer_target_counter);
        
        if (!is_container)
        {
            scr_create_context_menu("Take_Loot");
        }
        else
        {
            var _has_owner = scr_inv_atr("HasOwner");
            
            if (_has_owner != UnknownEnum.Value_1 && _has_owner != UnknownEnum.Value_2)
                scr_create_context_menu("Take_Loot", "Open_Bag");
            else
                scr_create_context_menu("Take_Loot");
        }
        
        with (o_buffer_target_counter)
            instance_destroy();
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
