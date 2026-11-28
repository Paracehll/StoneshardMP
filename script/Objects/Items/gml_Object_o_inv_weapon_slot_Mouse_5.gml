exit;

if (instance_exists(o_player))
{
    if (!ds_list_empty(o_player.lock_items))
        exit;
}

var sel = 0;

with (o_inv_slot)
{
    if (select)
        sel = 1;
}

if (children > 0)
{
    if (!sel)
    {
        identified = ds_map_find_value(children.data, "identified");
        
        if (instance_exists(o_trade_inventory))
        {
            if (object_is_ancestor(children.object_index, o_inv_consum) && children.object_index != o_inv_arrows)
                scr_create_context_menu("Sell_child", "Remove", "Use_scroll", "Drop_cons");
            else if (object_is_ancestor(children.object_index, o_inv_consum_passive))
                scr_create_context_menu("Sell_child", "Remove", "Use_scroll", "Drop");
            else
                scr_create_context_menu("Sell_child", "Remove", "Use_scroll", "Drop");
        }
        else
        {
            var _throw = "Throw";
            var _replace = "";
            
            if (ds_map_find_value(children.data, "is_cursed"))
                _throw = "";
            
            if (instance_exists(o_container_parent) || instance_exists(o_stash_inventory))
            {
                with (children)
                {
                    if (can_pick && !other.wound_block && !ds_map_find_value(data, "is_cursed"))
                        _replace = "Replace";
                }
            }
            
            if (object_is_ancestor(children.object_index, o_inv_consum_passive))
                scr_create_context_menu("Remove", _replace, _throw, "Use_scroll", "Drop");
            else if (object_is_ancestor(children.object_index, o_inv_consum) && children.object_index != o_inv_arrows)
                scr_create_context_menu("Switch_Ammo", "Remove", _replace, "Use_cons", "Use_scroll", _throw, "Drop_cons");
            else
                scr_create_context_menu("Load_Ammo", "Play", "Remove", _replace, "Use_scroll", "Repair", _throw, "Take_Apart", "Drop");
        }
    }
}
