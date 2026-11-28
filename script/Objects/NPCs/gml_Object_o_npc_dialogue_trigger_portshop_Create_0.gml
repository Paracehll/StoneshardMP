event_inherited();

condition_function = function()
{
    with (owner)
    {
        if (instance_is(self, 4563) && state == "work" && time_period != 2 && time_period != 3)
            return true;
    }
    
    return false;
};
