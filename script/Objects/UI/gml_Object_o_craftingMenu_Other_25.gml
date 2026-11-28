audio_play_sound(snd_ui_close_window_st, 1, 0);

if (parent != -4 && (instance_is(parent, 1915) || instance_is(parent, 7036)))
{
    scr_save_item(parent.loot_list, id, false, true);
}
else
{
    var _ownerID = id;
    var _inventoryID = o_inventory.id;
    
    with (o_inv_slot)
    {
        if (owner == _ownerID)
        {
            if (!scr_inventory_add(_inventoryID))
            {
                forced_drop = true;
                event_user(15);
            }
        }
    }
}

event_user(11);

with (o_invisible_skill)
{
    play_cancel_sound = false;
    event_user(15);
}

instance_destroy();
