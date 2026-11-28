event_inherited();

with (owner)
{
    with (instance_create_depth(x - 13, y - 13, 0, o_blood_puddle))
    {
        owner = other.id;
        duration = 7;
    }
    
    repeat (2)
    {
        var _array = scr_free_tile_array(x, y, 1);
        
        if (is_array(_array) && array_length(_array) > 0)
        {
            var _xx = (x + _array[0]) - 13;
            var _yy = (y + _array[1]) - 13;
            
            with (instance_create_depth(_xx, _yy, 0, o_blood_puddle))
            {
                owner = other.id;
                duration = 7;
            }
        }
    }
}
