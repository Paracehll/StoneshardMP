function scr_take_loot()
{
    scr_unitInterractImpact(5376, id, 5);
    
    with (o_floor_target)
    {
        instance_create_depth(other.x, other.y, 0, o_buffer_target);
        loot_target = other.loot_target;
        event_user(0);
        loot_target = -4;
    }
    
    loot_target = -4;
    
    if (on_take_event != -4)
        on_take_event();
}
