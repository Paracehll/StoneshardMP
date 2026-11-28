with (target)
{
    if (isVisible)
    {
        var _id = id;
        
        with (instance_create_depth(x + sleepOffsetX, y + sleepOffsetY, 0, o_sleep_indicator))
        {
            if (is_player(_id))
                depth = -11121;
        }
    }
}

alarm[5] = 10;
