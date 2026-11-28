function scr_stateEntranceRewind()
{
    if (state != "entrance_rewind")
    {
        if (scr_stateEntranceRewind_CanTransition())
        {
            state_store = state;
            state = "entrance_rewind";
            upspeed_time = choose(2, 3);
            return true;
        }
    }
    else
    {
        return true;
    }
    
    return false;
}
