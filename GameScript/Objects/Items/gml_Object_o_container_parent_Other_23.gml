is_close = true;

if (parent == -4)
{
    var lem = instance_create_depth(-10000, -10000, 0, o_lootemitter);
    
    with (o_inv_slot)
    {
        if (owner == other.id)
            ds_list_add(lem.list, id);
    }
    
    target = 500;
    alarm[0] = 1 + (6 * ds_list_size(lem.list));
}
else
{
    event_perform(ev_alarm, 0);
}

if (object_index == o_container)
    scr_guiLayoutOffsetUpdate(id, -10000, -10000);
