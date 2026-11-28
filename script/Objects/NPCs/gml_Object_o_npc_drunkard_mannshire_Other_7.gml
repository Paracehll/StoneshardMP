if (array_length(working_array) > 0)
{
    if (scr_tile_distance(id, target) == 0)
    {
        if (point < (array_length(working_array) - 1))
            point++;
        else
            point = 0;
        
        target = working_array[point];
        state = "idle";
        scr_update_FSM_NPC();
        state = "work";
    }
}
