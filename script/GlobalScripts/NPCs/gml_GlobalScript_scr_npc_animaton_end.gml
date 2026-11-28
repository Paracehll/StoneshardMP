function scr_roamer_animation_end()
{
    var _size = array_length(working_array);
    
    if (_size > 0 && state != "talk")
    {
        if (scr_tile_distance(id, target) == 0)
        {
            if (point < (_size - 1))
                point++;
            else
                point = 0;
            
            target = working_array[point];
            state = "idle";
            scr_update_FSM_NPC();
            state = "work";
        }
    }
}
