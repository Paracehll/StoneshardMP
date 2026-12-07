if (scr_chance_value(35))
{
    var _arr = choose([x - 26, y], [x + 26, y], [x, y + 26], [x, y - 26]);
    
    if (!position_meeting(_arr[0], _arr[1], object_index))
    {
        with (instance_create_depth(_arr[0], _arr[1], 0, object_index))
        {
            owner = other.owner;
            activation_duration = other.activation_duration;
        }
    }
}
