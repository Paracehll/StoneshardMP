event_inherited();
var _id = id;

with (o_stone_spikes_vengeance)
{
    var _placelist_array_length = array_length(placelist);
    
    for (var i = 0; i < _placelist_array_length; i += 2)
    {
        var _inst = scr_tile_get_instance(x, y);
        
        if (_inst == _id)
            instance_destroy();
    }
}
