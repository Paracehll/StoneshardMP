if (alarm[1] != -1)
    exit;

if (instance_exists(o_player))
{
    if (!ds_list_empty(o_player.lock_items))
        exit;
}

if (can_equip && object_is_ancestor(object_index, o_inv_consum_passive))
{
    event_inherited();
}
else if (instance_exists(owner) && !global.skill_activate && keyboard_check(vk_alt) && owner.object_index != o_trade_inventory && owner.object_index != o_reward_container && !object_is(object_index, 1136))
{
    if (scr_can_use_items() && is_allow_actions(true))
    {
        if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
        {
            scr_skill_call_buff(6161, 5376, id);
        }
        else
        {
            with (o_db_crowbar)
                event_user(6);
            
            event_user(14);
            
            if (can_stack && !instance_exists(o_split_stack_panel))
            {
                with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5795))
                {
                    owner = other.id;
                    event_user(15);
                }
            }
        }
    }
    else if (!equipped && object_is_ancestor(object_index, o_inv_backpack_parent))
    {
        if (instance_is(scr_inventory_get_right_current(), 4748))
        {
            var _slot = o_inv_back.children;
            
            if (slot != o_inv_back.slot)
                event_user(5);
            else if (!instance_exists(_slot) || scr_backpack_is_empty(_slot, o_inventory.id))
                event_user(5);
        }
    }
}
else
{
    event_inherited();
}
