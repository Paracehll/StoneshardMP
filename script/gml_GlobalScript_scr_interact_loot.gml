function scr_interact_loot(arg0)
{
    var interact_id = collision_point(x, y, o_loot, 0, 0);
    
    if (interact_id)
    {
        var interact;
        
        with (o_player)
            interact = scr_can_interract(interact_id, arg0, 0);
        
        return interact;
    }
    
    return -4;
}
