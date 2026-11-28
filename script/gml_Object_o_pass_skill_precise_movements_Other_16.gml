event_inherited();

if (instance_exists(o_player))
{
    if (is_open)
    {
        __dsDebuggerMapClear(data);
        
        with (owner)
        {
            if (x == other.target_x && y == other.target_y)
                other.save_counter++;
            else
                other.save_counter = 0;
        }
        
        save_counter = min(save_counter, 3);
        ds_map_replace(data, "Miscast_Chance", -3 * save_counter);
    }
    
    if (instance_exists(owner))
    {
        target_x = owner.draw_x;
        target_y = owner.draw_y;
    }
}
