var temp = deactivated_children;
deactivated_children = children;

if (children > 0)
{
    with (children)
    {
        equipped_slot = object_get_name(other.object_index);
        scr_guiLayoutOffsetUpdate(id, 0, -100000);
        is_drawning = 0;
        scr_item_select(false);
        image_xscale = 0;
        image_yscale = 0;
        equipped = false;
        equipped_id = -4;
        equipped_highlight_alpha = 0;
        is_deactivated = true;
        
        if (object_is(object_index, 1136))
            scr_torch_off(false, false);
        
        with (o_player)
            scr_atr_calc(id);
    }
}

if (instance_exists(temp))
    slot = temp.slot;

children = temp;

if (children > 0)
{
    with (children)
    {
        scr_guiLayoutOffsetUpdate(id, 0, 0);
        is_deactivated = false;
        equipped = other.equipped_number;
        equipped_id = other.id;
        event_user(1);
        
        if (!object_is_ancestor(object_index, o_inv_ammunition_parent))
        {
            event_perform(ev_step, ev_step_normal);
            event_perform(ev_step, ev_step_end);
        }
        
        if (object_is(object_index, 1136))
        {
            if (scr_instance_exists_in_list(3234, o_player.buffs))
                scr_torch_on(false, false);
        }
        
        with (o_player)
            scr_atr_calc(id);
    }
}

scr_guiContainerRebuild(id);
scr_guiContainerUpdate(id);
